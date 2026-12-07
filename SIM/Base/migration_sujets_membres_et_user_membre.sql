-- ============================================================================
-- Migration SQL autonome (sans Flyway) — SIM
--
-- Objectifs :
--   1. Deplacer les informations de contact de la personne responsable
--      (nom, prenom, telephone, email, whatsapp, adresse) de la table `sujets`
--      vers la table `sujets_membres`. `sujets` ne conserve que :
--      (id, libele, description, fonction).
--   2. Retirer la contrainte UNIQUE (id_membre, id_sujet) sur `sujets_membres`
--      pour autoriser plusieurs responsables sur un meme sujet dans un membre.
--   3. Synchroniser la vue `v_rendez_vous` pour lire ces 6 colonnes depuis
--      `sujets_membres` (les 40 colonnes exposees restent identiques).
--   4. Ajouter `id_membre` (FK nullable vers `membres(id)`) sur la table `users`.
--
-- Execution :
--   psql -h localhost -U postgres -d SIM -v ON_ERROR_STOP=1 -f migration_sujets_membres_et_user_membre.sql
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. Ajouter les colonnes personne responsable sur `sujets_membres`
-- ----------------------------------------------------------------------------
ALTER TABLE sujets_membres
    ADD COLUMN IF NOT EXISTS nom       VARCHAR(100),
    ADD COLUMN IF NOT EXISTS prenom    VARCHAR(100),
    ADD COLUMN IF NOT EXISTS telephone VARCHAR(30),
    ADD COLUMN IF NOT EXISTS email     VARCHAR(150),
    ADD COLUMN IF NOT EXISTS whatsapp  VARCHAR(30),
    ADD COLUMN IF NOT EXISTS adresse   TEXT;

-- ----------------------------------------------------------------------------
-- 2. Retirer la contrainte UNIQUE (id_membre, id_sujet) sur `sujets_membres`
-- ----------------------------------------------------------------------------
ALTER TABLE sujets_membres
    DROP CONSTRAINT IF EXISTS sujets_membres_id_membre_id_sujet_key;

-- ----------------------------------------------------------------------------
-- 3. Backfill : copier les donnees existantes de `sujets` vers `sujets_membres`
--    (uniquement si la colonne `nom` existe encore sur `sujets`)
-- ----------------------------------------------------------------------------
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
          AND table_name = 'sujets'
          AND column_name = 'nom'
    ) THEN
        UPDATE sujets_membres sm
        SET
            nom       = COALESCE(sm.nom, s.nom),
            prenom    = COALESCE(sm.prenom, s.prenom),
            telephone = COALESCE(sm.telephone, s.telephone),
            email     = COALESCE(sm.email, s.email),
            whatsapp  = COALESCE(sm.whatsapp, s.whatsapp),
            adresse   = COALESCE(sm.adresse, s.adresse)
        FROM sujets s
        WHERE s.id = sm.id_sujet;
    END IF;
END $$;

-- Garantir l'absence de NULL sur `sujets_membres.nom` avant de poser NOT NULL
UPDATE sujets_membres SET nom = 'Inconnu' WHERE nom IS NULL;
ALTER TABLE sujets_membres ALTER COLUMN nom SET NOT NULL;

-- ----------------------------------------------------------------------------
-- 4. Mettre a jour la vue `v_rendez_vous` AVANT de supprimer les colonnes
--    de `sujets` (les 4 vues derivees restent intactes car les colonnes de
--    sortie de `v_rendez_vous` ne changent pas)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_rendez_vous AS
SELECT
    rdv.id AS id_rendez_vous,

    -- INFORMATIONS DU DEMANDEUR (MEMBRE)
    m_demandeur.id AS id_demandeur,
    m_demandeur.intitule AS membre_demandeur,
    m_demandeur.logo AS logo_demandeur,
    m_demandeur.telephone AS telephone_membre_demandeur,
    m_demandeur.email AS email_membre_demandeur,
    m_demandeur.whatsapp AS whatsapp_membre_demandeur,
    m_demandeur.adresse AS adresse_membre_demandeur,

    sec_demandeur.id AS id_secteur_demandeur,
    sec_demandeur.libele AS secteur_demandeur,
    sec_demandeur.description AS description_secteur_demandeur,

    -- INFORMATIONS DU RECEVEUR (SUJET + RESPONSABLE DANS SUJETS_MEMBRES)
    sm_receveur.id AS id_receveur,

    s_receveur.id AS id_sujet_receveur,
    s_receveur.libele AS libele_sujet_receveur,
    s_receveur.description AS description_sujet_receveur,
    sm_receveur.nom AS nom_receveur,
    sm_receveur.prenom AS prenom_receveur,
    s_receveur.fonction AS fonction_receveur,
    sm_receveur.telephone AS telephone_receveur,
    sm_receveur.email AS email_receveur,
    sm_receveur.whatsapp AS whatsapp_receveur,
    sm_receveur.adresse AS adresse_receveur,

    m_receveur.id AS id_membre_receveur,
    m_receveur.intitule AS membre_receveur,
    m_receveur.logo AS logo_receveur,
    m_receveur.telephone AS telephone_membre_receveur,
    m_receveur.email AS email_membre_receveur,
    m_receveur.whatsapp AS whatsapp_membre_receveur,
    m_receveur.adresse AS adresse_membre_receveur,

    sec_receveur.id AS id_secteur_receveur,
    sec_receveur.libele AS secteur_receveur,
    sec_receveur.description AS description_secteur_receveur,

    -- INFORMATIONS DU RENDEZ-VOUS
    rdv.contexte,
    rdv.date_rdv,

    -- DERNIER STATUT
    COALESCE(
        st.id,
        (
            SELECT s.id
            FROM statut s
            WHERE s.libele = 'en attente'
        )
    ) AS id_statut,

    COALESCE(st.libele, 'en attente') AS statut,

    sr.date AS date_changement_statut,
    sr.remarque,

    -- HISTORIQUE COMPLET DES STATUTS
    COALESCE(
        (
            SELECT jsonb_agg(
                jsonb_build_object(
                    'id', hist.id,
                    'id_statut', hist.id_statut,
                    'statut', stat_hist.libele,
                    'date', hist.date,
                    'remarque', hist.remarque
                )
                ORDER BY hist.date DESC, hist.id DESC
            )
            FROM statut_rendez_vous hist
            JOIN statut stat_hist
                ON stat_hist.id = hist.id_statut
            WHERE hist.id_rendez_vous = rdv.id
        ),
        '[]'::jsonb
    ) AS historique_statuts,

    -- CRENEAUX HORAIRES
    COALESCE(
        (
            SELECT jsonb_agg(
                jsonb_build_object(
                    'id', ch.id,
                    'date_choix', ch.date_choix
                )
                ORDER BY ch.date_choix
            )
            FROM choix_horaire_demandeur ch
            WHERE ch.id_rendez_vous = rdv.id
        ),
        '[]'::jsonb
    ) AS creneaux

FROM rendez_vous rdv
JOIN membres m_demandeur
    ON m_demandeur.id = rdv.id_demandeur
JOIN secteurs sec_demandeur
    ON sec_demandeur.id = m_demandeur.id_secteur
JOIN sujets_membres sm_receveur
    ON sm_receveur.id = rdv.id_receveur
JOIN sujets s_receveur
    ON s_receveur.id = sm_receveur.id_sujet
JOIN membres m_receveur
    ON m_receveur.id = sm_receveur.id_membre
JOIN secteurs sec_receveur
    ON sec_receveur.id = m_receveur.id_secteur
LEFT JOIN LATERAL (
    SELECT
        srv.id,
        srv.id_statut,
        srv.date,
        srv.remarque
    FROM statut_rendez_vous srv
    WHERE srv.id_rendez_vous = rdv.id
    ORDER BY srv.date DESC, srv.id DESC
    LIMIT 1
) sr ON TRUE
LEFT JOIN statut st
    ON st.id = sr.id_statut;

-- ----------------------------------------------------------------------------
-- 5. Supprimer les colonnes deplacees de la table `sujets`
--    (`sujets` ne conserve que : id, libele, description, fonction)
-- ----------------------------------------------------------------------------
ALTER TABLE sujets
    DROP COLUMN IF EXISTS nom,
    DROP COLUMN IF EXISTS prenom,
    DROP COLUMN IF EXISTS telephone,
    DROP COLUMN IF EXISTS email,
    DROP COLUMN IF EXISTS whatsapp,
    DROP COLUMN IF EXISTS adresse;

-- ----------------------------------------------------------------------------
-- 6. Rattacher `users` a `membres` via `id_membre` (nullable)
-- ----------------------------------------------------------------------------
ALTER TABLE users
    ADD COLUMN IF NOT EXISTS id_membre INT NULL REFERENCES membres(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_users_membre ON users(id_membre);

-- S'assurer que le role applicatif `sim` conserve les droits sur la vue recreee
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO sim;

COMMIT;
