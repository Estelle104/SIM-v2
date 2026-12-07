-- Secteur

INSERT INTO secteurs (libele, description) VALUES
('Informatique et Technologie', 'Entreprises spécialisées dans les solutions informatiques et numériques.'),
('Agriculture', 'Entreprises spécialisées dans la production agricole.'),
('Bâtiment et Travaux Publics', 'Entreprises de construction et de génie civil.'),
('Commerce', 'Entreprises spécialisées dans la vente et la distribution.'),
('Transport et Logistique', 'Entreprises de transport de marchandises et de personnes.'),
('Finance et Assurance', 'Entreprises proposant des services financiers et d’assurance.'),
('Communication', 'Agences de communication et de marketing.'),
('Industrie', 'Entreprises spécialisées dans la production industrielle.')
ON CONFLICT (libele) DO NOTHING;

-- Activites
INSERT INTO activites (libele, description) VALUES
('Développement logiciel', 'Conception et développement d’applications.'),
('Développement web', 'Création de sites web et plateformes numériques.'),
('Développement mobile', 'Création d’applications mobiles Android et iOS.'),
('Vente de matériel informatique', 'Commercialisation de matériels informatiques.'),
('Production agricole', 'Production de produits agricoles.'),
('Construction immobilière', 'Construction de bâtiments et infrastructures.'),
('Vente de matériaux', 'Commercialisation de matériaux de construction.'),
('Transport de marchandises', 'Transport et livraison de marchandises.'),
('Marketing digital', 'Publicité et communication numérique.'),
('Conseil financier', 'Accompagnement et conseil en finance.')
ON CONFLICT (libele) DO NOTHING;

-- Membre
INSERT INTO membres (
    id_secteur, intitule, logo, telephone, email, whatsapp, adresse
) VALUES
(1, 'Techno Mada', 'techno_mada.png', '+261 34 12 345 67', 'contact@technomada.mg', '+261 34 12 345 67', 'Antananarivo, Analamahitsy'),
(1, 'Digital Solutions', 'digital.png', '+261 32 22 456 78', 'contact@digital.mg', '+261 32 22 456 78', 'Antananarivo, Ankorondrano'),
(2, 'Agri Plus', 'agriplus.png', '+261 33 45 678 90', 'contact@agriplus.mg', '+261 33 45 678 90', 'Antsirabe'),
(3, 'Bati Construction', 'bati.png', '+261 34 56 789 01', 'contact@bati.mg', '+261 34 56 789 01', 'Antananarivo, Ivandry'),
(4, 'Mada Commerce', 'commerce.png', '+261 32 67 890 12', 'contact@commerce.mg', '+261 32 67 890 12', 'Antananarivo, Behoririka'),
(5, 'Trans Mada', 'transmada.png', '+261 33 78 901 23', 'contact@transmada.mg', '+261 33 78 901 23', 'Toamasina'),
(6, 'Finance Expert', 'finance.png', '+261 34 89 012 34', 'contact@finance.mg', '+261 34 89 012 34', 'Antananarivo, Ankorondrano'),
(7, 'Media Communication', 'media.png', '+261 32 90 123 45', 'contact@media.mg', '+261 32 90 123 45', 'Antananarivo, Analamahitsy');

-- Activites Membres
INSERT INTO activites_membres (id_membre, id_activite) VALUES
(1, 1),
(1, 2),
(1, 4),
(2, 1),
(2, 2),
(2, 3),
(3, 5),
(4, 6),
(4, 7),
(5, 7),
(6, 8),
(7, 10),
(8, 9)
ON CONFLICT (id_membre, id_activite) DO NOTHING;

-- Sujet (6 categories officielles)
INSERT INTO sujets (
    libele, description, fonction
) VALUES
('Formation', 'Formations professionnelles, renforcement de capacites et ateliers.', 'Responsable Formation'),
('Transport et logistique', 'Fret, transit, transport de marchandises et chaine logistique.', 'Responsable Transport et Logistique'),
('Relationnelle', 'Relations publiques, communication, partenariats et reseautage.', 'Responsable Relations & Communication'),
('Direction', 'Direction generale, strategie et gouvernance d''entreprise.', 'Direction Generale'),
('Divers', 'Demandes transverses, administration, finance et autres sujets.', 'Responsable Administratif'),
('Offre', 'Offres commerciales, prestations, produits et opportunites B2B.', 'Responsable Commercial / Offres');

-- Sujets Membres (personnes responsables par membre)
INSERT INTO sujets_membres (
    id_membre, id_sujet, nom, prenom, telephone, email, whatsapp, adresse
) VALUES
(1, 4, 'Rakoto', 'Jean', '+261 34 11 111 11', 'jean@technomada.mg', '+261 34 11 111 11', 'Antananarivo'),
(2, 6, 'Rabe', 'Marie', '+261 32 22 222 22', 'marie@digital.mg', '+261 32 22 222 22', 'Antananarivo'),
(3, 6, 'Randria', 'Paul', '+261 33 33 333 33', 'paul@agriplus.mg', '+261 33 33 333 33', 'Antsirabe'),
(4, 4, 'Andria', 'Luc', '+261 34 44 444 44', 'luc@bati.mg', '+261 34 44 444 44', 'Antananarivo'),
(5, 6, 'Rasoanaivo', 'Julie', '+261 32 55 555 55', 'julie@commerce.mg', '+261 32 55 555 55', 'Antananarivo'),
(6, 2, 'Rakotoarisoa', 'Michel', '+261 33 66 666 66', 'michel@transmada.mg', '+261 33 66 666 66', 'Toamasina'),
(7, 5, 'Ravelo', 'Sarah', '+261 34 77 777 77', 'sarah@finance.mg', '+261 34 77 777 77', 'Antananarivo'),
(8, 3, 'Ramanana', 'David', '+261 32 88 888 88', 'david@media.mg', '+261 32 88 888 88', 'Antananarivo');


INSERT INTO statut_offres (libele) VALUES
('en attente'),
('publiee'),
('expiree'),
('annulee')
ON CONFLICT (libele) DO NOTHING;

INSERT INTO type_offres (libele) VALUES
('Promotion'),
('Partenariat'),
('Prestation de service'),
('Vente de produits'),
('Appel à collaboration'),
('Offre spéciale')
ON CONFLICT (libele) DO NOTHING;

INSERT INTO offres (
    id_type_offre, id_membre, titre_offre,
    descriptions, conditions, date_creation, date_fin_validite
) VALUES
(1, 1, 'Promotion sur les logiciels de gestion',
 'Réduction sur nos logiciels professionnels de gestion.',
 'Réduction de 20% pour toute souscription avant la fin de validité.',
 NOW(), CURRENT_DATE + 30),

(2, 2, 'Partenariat en développement web',
 'Recherche de partenaires pour développer des plateformes web.',
 'Partenariat ouvert aux entreprises membres.',
 NOW(), CURRENT_DATE + 60),

(4, 3, 'Vente de produits agricoles',
 'Proposition de produits agricoles locaux en gros.',
 'Commande minimum de 500 kg.',
 NOW(), CURRENT_DATE + 15),

(3, 4, 'Construction de bâtiments professionnels',
 'Proposition de services de construction de bâtiments.',
 'Devis disponible après étude du projet.',
 NOW(), CURRENT_DATE + 45),

(1, 5, 'Réduction sur les fournitures commerciales',
 'Promotion sur plusieurs catégories de produits.',
 'Réduction de 10% sur les commandes importantes.',
 NOW(), CURRENT_DATE + 20),

(3, 6, 'Service de transport professionnel',
 'Transport de marchandises dans plusieurs régions.',
 'Tarification selon la distance et le volume.',
 NOW(), CURRENT_DATE + 90),

(2, 7, 'Partenariat financier pour entreprises',
 'Accompagnement financier des entreprises membres.',
 'Étude préalable du dossier obligatoire.',
 NOW(), CURRENT_DATE + 60),

(6, 8, 'Campagne de communication digitale',
 'Offre spéciale de communication et marketing digital.',
 'Offre valable pour les nouveaux clients.',
 NOW(), CURRENT_DATE + 25);

 INSERT INTO cibles_offres (id_offre, id_membre) VALUES
(1, 2),
(1, 5),
(1, 8),

(2, 1),
(2, 4),
(2, 7),

(3, 5),
(3, 6),
(3, 4),

(4, 1),
(4, 5),

(5, 2),
(5, 3),
(5, 8),

(6, 3),
(6, 5),

(7, 1),
(7, 2),
(7, 4),

(8, 1),
(8, 3),
(8, 7)
ON CONFLICT (id_offre, id_membre) DO NOTHING;


INSERT INTO histo_offres (id_offre, id_statut_offre, remarque) VALUES
(1, 2, 'Offre publiée.'),
(2, 1, 'Offre en attente de validation.'),
(3, 2, 'Offre publiée.'),
(4, 2, 'Offre publiée.'),
(5, 1, 'Offre en attente de validation.'),
(6, 2, 'Offre publiée.'),
(7, 2, 'Offre publiée.'),
(8, 1, 'Offre en attente de validation.');

INSERT INTO rendez_vous (
    id_demandeur, id_receveur, contexte, date_rdv
) VALUES
(1, 2, 'Demande de partenariat pour un projet informatique.', NULL),
(3, 1, 'Présentation des produits agricoles.', NULL),
(4, 5, 'Discussion concernant un projet immobilier.', '2026-12-15 10:00:00'),
(5, 6, 'Proposition de collaboration commerciale.', NULL),
(2, 8, 'Présentation de solutions numériques.', '2026-12-17 14:00:00'),
(7, 3, 'Discussion sur un partenariat financier.', NULL);


INSERT INTO statut_rendez_vous (
    id_rendez_vous, id_statut, remarque
) VALUES
(1, 1, 'Demande envoyée, en attente de réponse.'),
(2, 1, 'Demande envoyée, en attente de réponse.'),
(3, 2, 'Rendez-vous accepté.'),
(4, 3, 'Demande refusée.'),
(5, 2, 'Rendez-vous confirmé.'),
(6, 4, 'Demande annulée.');


INSERT INTO choix_horaire_demandeur (
    id_rendez_vous, date_choix
) VALUES
(1, '2026-12-10 09:00:00'),
(1, '2026-12-11 14:00:00'),
(1, '2026-12-12 10:00:00'),

(2, '2026-12-13 09:00:00'),
(2, '2026-12-14 15:00:00'),

(4, '2026-12-16 10:00:00'),
(4, '2026-12-18 14:00:00'),

(6, '2026-12-20 09:00:00');

-- verificaton des donnees
SELECT 'secteurs' AS table_name, COUNT(*) FROM secteurs
UNION ALL
SELECT 'activites', COUNT(*) FROM activites
UNION ALL
SELECT 'membres', COUNT(*) FROM membres
UNION ALL
SELECT 'activites_membres', COUNT(*) FROM activites_membres
UNION ALL
SELECT 'sujets', COUNT(*) FROM sujets
UNION ALL
SELECT 'sujets_membres', COUNT(*) FROM sujets_membres
UNION ALL
SELECT 'rendez_vous', COUNT(*) FROM rendez_vous
UNION ALL
SELECT 'offres', COUNT(*) FROM offres;