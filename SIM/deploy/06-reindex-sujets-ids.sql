-- ============================================================================
-- Correctif des IDs de la table `sujets` (reindexation propre de 1 a 6)
--
-- Objectif :
--   Garantir que les 6 sujets officiels portent exactement les IDs 1 a 6
--   (identiques a 04-donnee-test.sql) et reinitialiser la sequence `sujets_id_seq`
--   a 6 pour que le prochain INSERT prenne l'ID 7.
--
--   1 : Formation
--   2 : Transport et logistique
--   3 : Relationnelle
--   4 : Direction
--   5 : Divers
--   6 : Offre
--
-- 100% deterministe, transactionnel et idempotent (aucune perte de donnees
-- sur `sujets_membres` ni `rendez_vous`).
-- ============================================================================

BEGIN;

DO $$
DECLARE
    already_clean BOOLEAN;
BEGIN
    SELECT (
        (SELECT COUNT(*) FROM sujets) = 6
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 1 AND libele = 'Formation')
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 2 AND libele = 'Transport et logistique')
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 3 AND libele = 'Relationnelle')
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 4 AND libele = 'Direction')
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 5 AND libele = 'Divers')
        AND EXISTS (SELECT 1 FROM sujets WHERE id = 6 AND libele = 'Offre')
    ) INTO already_clean;

    IF NOT already_clean THEN
        -- 1. Inserer les 6 sujets sur des IDs temporaires (1001..1006)
        INSERT INTO sujets (id, libele, description, fonction) VALUES
          (1001, 'Formation',               'Formations professionnelles, renforcement de capacites et ateliers.', 'Responsable Formation'),
          (1002, 'Transport et logistique', 'Fret, transit, transport de marchandises et chaine logistique.',      'Responsable Transport et Logistique'),
          (1003, 'Relationnelle',           'Relations publiques, communication, partenariats et reseautage.',     'Responsable Relations & Communication'),
          (1004, 'Direction',               'Direction generale, strategie et gouvernance d''entreprise.',         'Direction Generale'),
          (1005, 'Divers',                  'Demandes transverses, administration, finance et autres sujets.',     'Responsable Administratif'),
          (1006, 'Offre',                   'Offres commerciales, prestations, produits et opportunites B2B.',     'Responsable Commercial / Offres')
        ON CONFLICT (id) DO NOTHING;

        -- 2. Basculer toutes les references `sujets_membres.id_sujet` vers 1001..1006
        UPDATE sujets_membres sm
        SET id_sujet = CASE s.libele
            WHEN 'Formation'               THEN 1001
            WHEN 'Transport et logistique' THEN 1002
            WHEN 'Relationnelle'           THEN 1003
            WHEN 'Direction'               THEN 1004
            WHEN 'Divers'                  THEN 1005
            WHEN 'Offre'                   THEN 1006
            ELSE 1005
        END
        FROM sujets s
        WHERE sm.id_sujet = s.id
          AND s.id NOT BETWEEN 1001 AND 1006;

        -- 3. Supprimer les anciens enregistrements (y compris 9..14 ou 1..8)
        DELETE FROM sujets WHERE id NOT BETWEEN 1001 AND 1006;

        -- 4. Inserer les 6 sujets officiels sur les IDs definitifs 1..6
        INSERT INTO sujets (id, libele, description, fonction) VALUES
          (1, 'Formation',               'Formations professionnelles, renforcement de capacites et ateliers.', 'Responsable Formation'),
          (2, 'Transport et logistique', 'Fret, transit, transport de marchandises et chaine logistique.',      'Responsable Transport et Logistique'),
          (3, 'Relationnelle',           'Relations publiques, communication, partenariats et reseautage.',     'Responsable Relations & Communication'),
          (4, 'Direction',               'Direction generale, strategie et gouvernance d''entreprise.',         'Direction Generale'),
          (5, 'Divers',                  'Demandes transverses, administration, finance et autres sujets.',     'Responsable Administratif'),
          (6, 'Offre',                   'Offres commerciales, prestations, produits et opportunites B2B.',     'Responsable Commercial / Offres');

        -- 5. Basculer `sujets_membres.id_sujet` de 1001..1006 vers 1..6
        UPDATE sujets_membres
        SET id_sujet = id_sujet - 1000
        WHERE id_sujet BETWEEN 1001 AND 1006;

        -- 6. Supprimer les lignes temporaires 1001..1006
        DELETE FROM sujets WHERE id BETWEEN 1001 AND 1006;
    END IF;
END $$;

-- Reinitialiser la sequence `sujets_id_seq` a MAX(id) (= 6)
SELECT setval(
    pg_get_serial_sequence('sujets', 'id'),
    (SELECT COALESCE(MAX(id), 1) FROM sujets),
    true
);

COMMIT;

-- Verification
SELECT id, libele, fonction FROM sujets ORDER BY id;
SELECT s.id, s.libele, COUNT(sm.id) AS nb_responsables
FROM sujets s
LEFT JOIN sujets_membres sm ON sm.id_sujet = s.id
GROUP BY s.id, s.libele
ORDER BY s.id;
