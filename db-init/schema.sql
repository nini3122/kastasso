-- =============================================================================
-- KAST'ASSO - Schéma de base de données
-- =============================================================================
-- Ce fichier est exécuté automatiquement au premier démarrage du conteneur MySQL
-- (monté dans /docker-entrypoint-initdb.d via docker-compose.yml).
--
-- Il contient UNIQUEMENT la structure des tables + des données de référence
-- (catégories, postes, régimes alimentaires, etc.).
-- AUCUNE donnée personnelle n'est incluse.
--
-- Le compte administrateur se crée après coup avec :
--     php scripts/creer_admin.php
-- =============================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

-- -----------------------------------------------------------------------------
-- Tables de référence (sans dépendances)
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `admin` (
  `Id_Admin` int(11) NOT NULL AUTO_INCREMENT,
  `identifiant` varchar(100) NOT NULL,
  `Mail` varchar(255) NOT NULL,
  `Mot_de_passe` varchar(255) NOT NULL,
  `token_reset` varchar(255) DEFAULT NULL,
  `token_reset_expires` datetime DEFAULT NULL,
  PRIMARY KEY (`Id_Admin`),
  UNIQUE KEY `uq_admin_mail` (`Mail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `categorie_evenement` (
  `Id_Categorie_evenement` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(100) NOT NULL,
  PRIMARY KEY (`Id_Categorie_evenement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `poste` (
  `Id_Poste` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(100) NOT NULL,
  `niveau` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`Id_Poste`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `regimes_alimentaires` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `date_creation` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `restriction_alimentaire` (
  `Id_Restriction_alimentaire` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(100) NOT NULL,
  PRIMARY KEY (`Id_Restriction_alimentaire`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `preference_alimentaire` (
  `Id_Preference_alimentaire` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(100) NOT NULL,
  PRIMARY KEY (`Id_Preference_alimentaire`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Membres
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `membre` (
  `Id_Membre` int(11) NOT NULL AUTO_INCREMENT,
  `Prenom` varchar(100) NOT NULL,
  `Nom` varchar(100) NOT NULL,
  `Sexe` char(1) DEFAULT NULL,
  `Mail` varchar(255) NOT NULL,
  `Mot_de_passe` varchar(255) NOT NULL,
  `Telephone` varchar(20) DEFAULT NULL,
  `Url_Photo_Profil` varchar(255) DEFAULT NULL,
  `Taille_Teeshirt` varchar(5) DEFAULT NULL,
  `Taille_Pull` varchar(5) DEFAULT NULL,
  `Adherent` tinyint(1) NOT NULL DEFAULT 0,
  `Statut_adhesion` varchar(20) DEFAULT NULL,
  `Date_demande_adhesion` datetime DEFAULT NULL,
  `Date_validation_adhesion` datetime DEFAULT NULL,
  `Message_adhesion` text DEFAULT NULL,
  `Url_Adhesion` varchar(255) DEFAULT NULL,
  `Statut_compte` varchar(20) NOT NULL DEFAULT 'en_attente',
  `Date_statut_compte` datetime DEFAULT NULL,
  `Message_statut_compte` varchar(255) DEFAULT NULL,
  `Commentaire_Alimentaire` text DEFAULT NULL,
  `regime_alimentaire_id` int(11) DEFAULT NULL,
  `Gestionnaire` tinyint(1) NOT NULL DEFAULT 0,
  `Date_creation` datetime DEFAULT current_timestamp(),
  `token_reset` varchar(255) DEFAULT NULL,
  `token_reset_expires` datetime DEFAULT NULL,
  PRIMARY KEY (`Id_Membre`),
  UNIQUE KEY `uq_membre_mail` (`Mail`),
  KEY `fk_membre_regime` (`regime_alimentaire_id`),
  CONSTRAINT `fk_membre_regime` FOREIGN KEY (`regime_alimentaire_id`)
    REFERENCES `regimes_alimentaires` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Évènements
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `event_sportif` (
  `Id_Event_sportif` int(11) NOT NULL AUTO_INCREMENT,
  `Titre` varchar(255) NOT NULL,
  `Descriptif` text DEFAULT NULL,
  `Adresse` varchar(255) DEFAULT NULL,
  `Code_Postal` varchar(10) DEFAULT NULL,
  `Ville` varchar(100) DEFAULT NULL,
  `Lien_Maps` varchar(500) DEFAULT NULL,
  `Date_Visibilite` date DEFAULT NULL,
  `Date_Cloture` date DEFAULT NULL,
  `Id_Categorie_evenement` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id_Event_sportif`),
  KEY `fk_es_categorie` (`Id_Categorie_evenement`),
  CONSTRAINT `fk_es_categorie` FOREIGN KEY (`Id_Categorie_evenement`)
    REFERENCES `categorie_evenement` (`Id_Categorie_evenement`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `event_associatif` (
  `Id_Event_associatif` int(11) NOT NULL AUTO_INCREMENT,
  `Titre` varchar(255) NOT NULL,
  `Descriptif` text DEFAULT NULL,
  `Adresse` varchar(255) DEFAULT NULL,
  `Code_Postal` varchar(10) DEFAULT NULL,
  `Ville` varchar(100) DEFAULT NULL,
  `Lien_Maps` varchar(500) DEFAULT NULL,
  `Date_Visibilite` date DEFAULT NULL,
  `Date_Cloture` date DEFAULT NULL,
  `Date_Evenement` date DEFAULT NULL,
  `Tarif` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Prive` tinyint(1) NOT NULL DEFAULT 0,
  `Url_HelloAsso` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Id_Event_associatif`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `creneau_event` (
  `Id_creneau` int(11) NOT NULL AUTO_INCREMENT,
  `Type` varchar(100) DEFAULT NULL,
  `Commentaire` text DEFAULT NULL,
  `Date_creneau` date DEFAULT NULL,
  `Heure_Debut` time DEFAULT NULL,
  `Heure_Fin` time DEFAULT NULL,
  `Id_Event_sportif` int(11) NOT NULL,
  PRIMARY KEY (`Id_creneau`),
  KEY `fk_creneau_event_sportif` (`Id_Event_sportif`),
  CONSTRAINT `fk_creneau_event_sportif` FOREIGN KEY (`Id_Event_sportif`)
    REFERENCES `event_sportif` (`Id_Event_sportif`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Tables d'association / de liaison
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `creneau_poste` (
  `Id_creneau` int(11) NOT NULL,
  `Id_Poste` int(11) NOT NULL,
  PRIMARY KEY (`Id_creneau`,`Id_Poste`),
  KEY `fk_cp_poste` (`Id_Poste`),
  CONSTRAINT `fk_cp_creneau` FOREIGN KEY (`Id_creneau`)
    REFERENCES `creneau_event` (`Id_creneau`) ON DELETE CASCADE,
  CONSTRAINT `fk_cp_poste` FOREIGN KEY (`Id_Poste`)
    REFERENCES `poste` (`Id_Poste`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `aide_benevole` (
  `Id_creneau` int(11) NOT NULL,
  `Id_Membre` int(11) NOT NULL,
  `Presence` tinyint(1) NOT NULL DEFAULT 0,
  `Preference_Poste` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id_creneau`,`Id_Membre`),
  KEY `fk_ab_membre` (`Id_Membre`),
  KEY `fk_ab_poste` (`Preference_Poste`),
  CONSTRAINT `fk_ab_creneau` FOREIGN KEY (`Id_creneau`)
    REFERENCES `creneau_event` (`Id_creneau`) ON DELETE CASCADE,
  CONSTRAINT `fk_ab_membre` FOREIGN KEY (`Id_Membre`)
    REFERENCES `membre` (`Id_Membre`) ON DELETE CASCADE,
  CONSTRAINT `fk_ab_poste` FOREIGN KEY (`Preference_Poste`)
    REFERENCES `poste` (`Id_Poste`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `participer` (
  `Id_Membre` int(11) NOT NULL,
  `Id_Event_associatif` int(11) NOT NULL,
  `Paiement` tinyint(1) NOT NULL DEFAULT 0,
  `nb_invites` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`Id_Membre`,`Id_Event_associatif`),
  KEY `fk_part_event` (`Id_Event_associatif`),
  CONSTRAINT `fk_part_membre` FOREIGN KEY (`Id_Membre`)
    REFERENCES `membre` (`Id_Membre`) ON DELETE CASCADE,
  CONSTRAINT `fk_part_event` FOREIGN KEY (`Id_Event_associatif`)
    REFERENCES `event_associatif` (`Id_Event_associatif`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `accompagnateur_event_asso` (
  `Id_Accompagnateur` int(11) NOT NULL AUTO_INCREMENT,
  `Id_Membre` int(11) NOT NULL,
  `Id_Event_associatif` int(11) NOT NULL,
  `Nom` varchar(100) NOT NULL,
  `Prenom` varchar(100) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Tarif` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Date_ajout` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`Id_Accompagnateur`),
  KEY `fk_acc_membre` (`Id_Membre`),
  KEY `fk_acc_event` (`Id_Event_associatif`),
  CONSTRAINT `fk_acc_membre` FOREIGN KEY (`Id_Membre`)
    REFERENCES `membre` (`Id_Membre`) ON DELETE CASCADE,
  CONSTRAINT `fk_acc_event` FOREIGN KEY (`Id_Event_associatif`)
    REFERENCES `event_associatif` (`Id_Event_associatif`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `liaison_regime` (
  `Id_Membre` int(11) NOT NULL,
  `Id_Restriction_alimentaire` int(11) NOT NULL,
  PRIMARY KEY (`Id_Membre`,`Id_Restriction_alimentaire`),
  KEY `fk_lr_restriction` (`Id_Restriction_alimentaire`),
  CONSTRAINT `fk_lr_membre` FOREIGN KEY (`Id_Membre`)
    REFERENCES `membre` (`Id_Membre`) ON DELETE CASCADE,
  CONSTRAINT `fk_lr_restriction` FOREIGN KEY (`Id_Restriction_alimentaire`)
    REFERENCES `restriction_alimentaire` (`Id_Restriction_alimentaire`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `liaison_pref` (
  `Id_Membre` int(11) NOT NULL,
  `Id_Preference_alimentaire` int(11) NOT NULL,
  PRIMARY KEY (`Id_Membre`,`Id_Preference_alimentaire`),
  KEY `fk_lp_preference` (`Id_Preference_alimentaire`),
  CONSTRAINT `fk_lp_membre` FOREIGN KEY (`Id_Membre`)
    REFERENCES `membre` (`Id_Membre`) ON DELETE CASCADE,
  CONSTRAINT `fk_lp_preference` FOREIGN KEY (`Id_Preference_alimentaire`)
    REFERENCES `preference_alimentaire` (`Id_Preference_alimentaire`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- Données de référence (nécessaires au bon fonctionnement de l'application)
-- =============================================================================

INSERT INTO `categorie_evenement` (`libelle`) VALUES
('Football'),
('Basketball'),
('Course à pied'),
('Tournoi'),
('Autre');

INSERT INTO `poste` (`libelle`, `niveau`) VALUES
('Accueil', 1),
('Buvette', 1),
('Arbitrage', 3),
('Logistique', 2),
('Sécurité', 2);

INSERT INTO `regimes_alimentaires` (`nom`) VALUES
('Végétarien'),
('Végétalien'),
('Sans porc'),
('Halal'),
('Casher');

INSERT INTO `restriction_alimentaire` (`libelle`) VALUES
('Sans gluten'),
('Sans lactose'),
('Allergie aux fruits à coque'),
('Allergie aux arachides');

INSERT INTO `preference_alimentaire` (`libelle`) VALUES
('Peu épicé'),
('Sans alcool'),
('Plat froid');

-- =============================================================================
-- Compte administrateur : à créer avec `php scripts/creer_admin.php`
-- (aucun compte n'est inséré ici pour ne pas exposer de mot de passe).
-- =============================================================================
