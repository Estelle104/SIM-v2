-- ============================================================================
-- Correctifs post-migration + 6 sujets officiels + Donnees de test multi-users
--
-- Prerequis :
--   1. La base contient les donnees de 04-donnee-test.sql (8 membres)
--   2. La migration SIM/Base/migration_sujets_membres_et_user_membre.sql a ete
--      executee au prealable.
--
-- Ce script (100% deterministe et idempotent) :
--   - NE TOUCHE PAS au compte admin `SIM` (id_membre reste NULL).
--   - Installe les 6 sujets officiels :
--       Formation, Transport et logistique, Relationnelle,
--       Direction, Divers, Offre
--   - Reaffecte les `sujets_membres` existants vers ces 6 sujets puis supprime
--     les anciens sujets sans perdre aucun collaborateur ni rendez-vous.
--   - Cree 8 comptes utilisateurs rattaches aux 8 entreprises (mot de passe : S26IM).
--   - Ajoute des collaborateurs couvrant les 6 sujets (dont multi-responsables).
--   - Ajoute 6 rendez-vous realistes (recus & envoyes, tous statuts).
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. Inserer les 6 sujets officiels s'ils n'existent pas encore
-- ----------------------------------------------------------------------------
INSERT INTO sujets (libele, description, fonction)
SELECT v.libele, v.description, v.fonction
FROM (VALUES
  ('Formation',               'Formations professionnelles, renforcement de capacites et ateliers.', 'Responsable Formation'),
  ('Transport et logistique', 'Fret, transit, transport de marchandises et chaine logistique.',      'Responsable Transport et Logistique'),
  ('Relationnelle',           'Relations publiques, communication, partenariats et reseautage.',     'Responsable Relations & Communication'),
  ('Direction',               'Direction generale, strategie et gouvernance d''entreprise.',         'Direction Generale'),
  ('Divers',                  'Demandes transverses, administration, finance et autres sujets.',     'Responsable Administratif'),
  ('Offre',                   'Offres commerciales, prestations, produits et opportunites B2B.',     'Responsable Commercial / Offres')
) AS v(libele, description, fonction)
WHERE NOT EXISTS (SELECT 1 FROM sujets s WHERE s.libele = v.libele);

-- ----------------------------------------------------------------------------
-- 2. Reaffecter les sujets_membres existants des anciens sujets vers les 6
--    sujets officiels, puis supprimer les anciens sujets
-- ----------------------------------------------------------------------------
UPDATE sujets_membres sm
SET id_sujet = (SELECT id FROM sujets WHERE libele = 'Direction' LIMIT 1)
FROM sujets old_s
WHERE sm.id_sujet = old_s.id
  AND old_s.libele IN ('Partenariat informatique', 'Projet immobilier');

UPDATE sujets_membres sm
SET id_sujet = (SELECT id FROM sujets WHERE libele = 'Offre' LIMIT 1)
FROM sujets old_s
WHERE sm.id_sujet = old_s.id
  AND old_s.libele IN ('Solutions numériques', 'Approvisionnement agricole', 'Distribution commerciale');

UPDATE sujets_membres sm
SET id_sujet = (SELECT id FROM sujets WHERE libele = 'Transport et logistique' LIMIT 1)
FROM sujets old_s
WHERE sm.id_sujet = old_s.id
  AND old_s.libele = 'Transport logistique';

UPDATE sujets_membres sm
SET id_sujet = (SELECT id FROM sujets WHERE libele = 'Divers' LIMIT 1)
FROM sujets old_s
WHERE sm.id_sujet = old_s.id
  AND old_s.libele = 'Services financiers';

UPDATE sujets_membres sm
SET id_sujet = (SELECT id FROM sujets WHERE libele = 'Relationnelle' LIMIT 1)
FROM sujets old_s
WHERE sm.id_sujet = old_s.id
  AND old_s.libele = 'Communication digitale';

-- Supprimer les anciens sujets qui ne font pas partie des 6 sujets officiels
DELETE FROM sujets
WHERE libele NOT IN (
  'Formation',
  'Transport et logistique',
  'Relationnelle',
  'Direction',
  'Divers',
  'Offre'
);

-- ----------------------------------------------------------------------------
-- 3. Creation de 8 utilisateurs rattaches aux 8 membres (mot de passe : S26IM)
--    Le compte admin `SIM` n'est pas modifie (id_membre reste NULL).
-- ----------------------------------------------------------------------------
INSERT INTO users (name, email, password, role_id, id_membre)
SELECT v.username, v.email, '$2a$10$1fJ1.n4GAf9XMW5tl.ZCnOKBcYhr3Pdtc9J2eO9ondqytQPnws/rS', r.id, m.id
FROM (VALUES
  ('technomada',       'user@technomada.mg', 'Techno Mada'),
  ('digitalsolutions', 'user@digital.mg',    'Digital Solutions'),
  ('agriplus',         'user@agriplus.mg',   'Agri Plus'),
  ('bati',             'user@bati.mg',       'Bati Construction'),
  ('madacommerce',     'user@commerce.mg',   'Mada Commerce'),
  ('transmada',        'user@transmada.mg',  'Trans Mada'),
  ('financeexpert',    'user@finance.mg',    'Finance Expert'),
  ('mediacom',         'user@media.mg',      'Media Communication')
) AS v(username, email, membre_intitule)
JOIN roles r   ON r.name = 'ROLE_ADMIN'
JOIN membres m ON m.intitule = v.membre_intitule
ON CONFLICT (name) DO NOTHING;

-- ----------------------------------------------------------------------------
-- 4. Collaborateurs supplementaires dans `sujets_membres` couvrant les 6
--    sujets officiels (y compris Formation et multi-responsables)
-- ----------------------------------------------------------------------------
INSERT INTO sujets_membres (id_membre, id_sujet, nom, prenom, telephone, email, whatsapp, adresse)
SELECT m.id, s.id, v.nom, v.prenom, v.tel, v.email, v.wa, v.adr
FROM (VALUES
  -- 2e responsable sur (Techno Mada, Direction)
  ('Techno Mada',       'Direction',               'Andrianina',  'Lova',    '+261 34 11 111 12', 'lova@technomada.mg',   '+261 34 11 111 12', 'Antananarivo, Analamahitsy'),
  -- Sujet Formation chez Techno Mada
  ('Techno Mada',       'Formation',               'Rasoamanana', 'Hery',    '+261 34 11 111 13', 'hery@technomada.mg',   '+261 34 11 111 13', 'Antananarivo, Analamahitsy'),
  -- 2e responsable sur (Digital Solutions, Offre)
  ('Digital Solutions', 'Offre',                   'Rakotobe',    'Nadia',   '+261 32 22 222 23', 'nadia@digital.mg',     '+261 32 22 222 23', 'Antananarivo, Ankorondrano'),
  -- Sujet Formation chez Digital Solutions
  ('Digital Solutions', 'Formation',               'Rajaonarivo', 'Tiana',   '+261 32 22 222 24', 'tiana@digital.mg',     '+261 32 22 222 24', 'Antananarivo, Ankorondrano'),
  -- Sujet Transport et logistique chez Agri Plus
  ('Agri Plus',         'Transport et logistique', 'Razafindrabe','Miora',   '+261 33 33 333 34', 'miora@agriplus.mg',    '+261 33 33 333 34', 'Antsirabe'),
  -- Sujet Relationnelle chez Mada Commerce
  ('Mada Commerce',     'Relationnelle',           'Raveloson',   'Patrick', '+261 32 55 555 56', 'patrick@commerce.mg',  '+261 32 55 555 56', 'Antananarivo, Behoririka')
) AS v(membre_intitule, sujet_libele, nom, prenom, tel, email, wa, adr)
JOIN membres m ON m.intitule = v.membre_intitule
JOIN sujets s  ON s.libele   = v.sujet_libele
WHERE NOT EXISTS (
  SELECT 1 FROM sujets_membres sm WHERE sm.email = v.email
);

-- ----------------------------------------------------------------------------
-- 5. Rendez-vous supplementaires realistes (Recus / Envoyes, tous statuts)
-- ----------------------------------------------------------------------------
DO $$
DECLARE
  m_techno INT; m_digital INT; m_agri INT; m_bati INT; m_commerce INT; m_finance INT;
  sm_lova INT; sm_nadia INT; sm_miora INT; sm_patrick INT; sm_sarah INT;
  st_attente INT; st_accepte INT; st_refuse INT; st_annule INT;
  rdv_id INT;
BEGIN
  SELECT id INTO m_techno   FROM membres WHERE intitule = 'Techno Mada';
  SELECT id INTO m_digital  FROM membres WHERE intitule = 'Digital Solutions';
  SELECT id INTO m_agri     FROM membres WHERE intitule = 'Agri Plus';
  SELECT id INTO m_bati     FROM membres WHERE intitule = 'Bati Construction';
  SELECT id INTO m_commerce FROM membres WHERE intitule = 'Mada Commerce';
  SELECT id INTO m_finance  FROM membres WHERE intitule = 'Finance Expert';

  SELECT id INTO sm_lova    FROM sujets_membres WHERE email = 'lova@technomada.mg';
  SELECT id INTO sm_nadia   FROM sujets_membres WHERE email = 'nadia@digital.mg';
  SELECT id INTO sm_miora   FROM sujets_membres WHERE email = 'miora@agriplus.mg';
  SELECT id INTO sm_patrick FROM sujets_membres WHERE email = 'patrick@commerce.mg';
  SELECT id INTO sm_sarah   FROM sujets_membres WHERE email = 'sarah@finance.mg';

  SELECT id INTO st_attente FROM statut WHERE libele = 'en attente';
  SELECT id INTO st_accepte FROM statut WHERE libele = 'accepter';
  SELECT id INTO st_refuse  FROM statut WHERE libele = 'refuser';
  SELECT id INTO st_annule  FROM statut WHERE libele = 'annuler';

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Integration API bancaire et paiement mobile.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_finance, sm_lova, 'Integration API bancaire et paiement mobile.', '2026-12-18 09:30:00')
    RETURNING id INTO rdv_id;
    INSERT INTO choix_horaire_demandeur (id_rendez_vous, date_choix) VALUES
      (rdv_id, '2026-12-18 09:30:00'),
      (rdv_id, '2026-12-19 14:00:00');
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque) VALUES
      (rdv_id, st_attente, '2026-12-06 09:00:00', 'Demande envoyee.'),
      (rdv_id, st_accepte, '2026-12-07 10:00:00', 'Creneau confirme avec la direction.');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Co-traitance developpement application mobile SIM.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_techno, sm_nadia, 'Co-traitance developpement application mobile SIM.', '2026-12-19 11:00:00')
    RETURNING id INTO rdv_id;
    INSERT INTO choix_horaire_demandeur (id_rendez_vous, date_choix) VALUES
      (rdv_id, '2026-12-19 11:00:00');
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque) VALUES
      (rdv_id, st_attente, '2026-12-06 10:00:00', 'Demande initiale.'),
      (rdv_id, st_accepte, '2026-12-07 11:30:00', 'Valide pour revue d''architecture.');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Refonte site e-commerce en urgence sur 1 semaine.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_commerce, sm_lova, 'Refonte site e-commerce en urgence sur 1 semaine.', NULL)
    RETURNING id INTO rdv_id;
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque) VALUES
      (rdv_id, st_attente, '2026-12-05 14:00:00', 'Demande envoyee.'),
      (rdv_id, st_refuse,  '2026-12-06 16:00:00', 'Delai trop court, planning complet sur decembre.');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Audit conformite et financement croissance 2027.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_digital, sm_sarah, 'Audit conformite et financement croissance 2027.', NULL)
    RETURNING id INTO rdv_id;
    INSERT INTO choix_horaire_demandeur (id_rendez_vous, date_choix) VALUES
      (rdv_id, '2026-12-21 10:00:00'),
      (rdv_id, '2026-12-22 15:00:00');
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque)
    VALUES (rdv_id, st_attente, '2026-12-07 08:45:00', 'En attente de disponibilite.');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Contrat annuel livraison produits frais Antananarivo.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_commerce, sm_miora, 'Contrat annuel livraison produits frais Antananarivo.', NULL)
    RETURNING id INTO rdv_id;
    INSERT INTO choix_horaire_demandeur (id_rendez_vous, date_choix) VALUES
      (rdv_id, '2026-12-20 09:00:00'),
      (rdv_id, '2026-12-21 14:30:00');
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque)
    VALUES (rdv_id, st_attente, '2026-12-07 09:30:00', 'Demande envoyee.');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM rendez_vous WHERE contexte = 'Commande groupee equipements de chantier.') THEN
    INSERT INTO rendez_vous (id_demandeur, id_receveur, contexte, date_rdv)
    VALUES (m_bati, sm_patrick, 'Commande groupee equipements de chantier.', '2026-12-23 10:00:00')
    RETURNING id INTO rdv_id;
    INSERT INTO statut_rendez_vous (id_rendez_vous, id_statut, date, remarque) VALUES
      (rdv_id, st_attente, '2026-12-04 11:00:00', 'Demande creee.'),
      (rdv_id, st_accepte, '2026-12-05 15:00:00', 'RDV valide.'),
      (rdv_id, st_annule,  '2026-12-07 13:00:00', 'Chantier reporte au trimestre suivant.');
  END IF;
END $$;

COMMIT;

-- Verification finale
SELECT 'users' AS table_name, COUNT(*) FROM users
UNION ALL SELECT 'membres', COUNT(*) FROM membres
UNION ALL SELECT 'sujets', COUNT(*) FROM sujets
UNION ALL SELECT 'sujets_membres', COUNT(*) FROM sujets_membres
UNION ALL SELECT 'rendez_vous', COUNT(*) FROM rendez_vous
UNION ALL SELECT 'offres', COUNT(*) FROM offres;
