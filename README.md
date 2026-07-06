# KAST'ASSO

Application web de gestion d'une association de CrossFit. Elle centralise les adhésions des membres, l'organisation des événements sportifs et associatifs, la gestion des créneaux de bénévolat et le suivi des participants.

Projet développé en équipe dans un cadre académique.

---

## Fonctionnalités

- **Gestion des membres** — inscription, demande d'adhésion avec dépôt de document, édition du profil, prise en compte des régimes, restrictions et préférences alimentaires.
- **Authentification** — connexion sécurisée, réinitialisation de mot de passe par email, limitation des tentatives de connexion.
- **Gestion des rôles** — trois niveaux d'accès (administrateur, gestionnaire, membre), chacun disposant de son tableau de bord et de ses permissions.
- **Événements sportifs** — création d'événements, définition de créneaux horaires et de postes de bénévoles, inscription des bénévoles et suivi des présences.
- **Événements associatifs** — billetterie (tarif, invités, intégration HelloAsso), gestion des participants et de leurs accompagnateurs.
- **Notifications par email** — confirmations d'inscription et de désinscription, validation ou refus d'adhésion, rappels automatiques des créneaux.
- **Espace d'administration** — gestion des membres, des catégories d'événements, des postes et des régimes alimentaires.

---

## Stack technique

| Domaine | Technologies |
|---------|--------------|
| Back-end | PHP 8.2, architecture MVC |
| Base de données | MySQL 8.0 |
| Bibliothèques | [PHPMailer](https://github.com/PHPMailer/PHPMailer) (emails), [TCPDF](https://github.com/tecnickcom/TCPDF) (génération de PDF) |
| Conteneurisation | Docker, Docker Compose (Apache, MySQL, phpMyAdmin) |
| Déploiement | Railway (FrankenPHP, Caddy) |

---

## Installation

### Prérequis

- [Docker](https://www.docker.com/) et Docker Compose
- [Composer](https://getcomposer.org/)

### 1. Récupérer le projet

```bash
git clone https://github.com/<compte>/kastasso.git
cd kastasso
```

### 2. Installer les dépendances

```bash
composer install
```

> Le dossier `vendor/` n'est pas versionné ; cette étape est requise avant la construction de l'image Docker.

### 3. Configurer l'environnement

```bash
cp .env.example .env
```

Renseigner ensuite les variables du fichier `.env` (voir la section [Configuration](#configuration)).

### 4. Déclarer les secrets

Les identifiants sensibles ne figurent pas dans `.env` : ils sont lus depuis le dossier `secrets/`, non versionné. Créer ce dossier et y placer un fichier par secret :

```bash
mkdir secrets
echo "<nom_de_la_base>"       > secrets/db_name.txt
echo "<utilisateur_bdd>"      > secrets/db_user.txt
echo "<mot_de_passe_bdd>"     > secrets/db_password.txt
echo "<mot_de_passe_root>"    > secrets/mysql_root_password.txt
echo "<identifiant_smtp>"     > secrets/mail_username.txt
echo "<mot_de_passe_smtp>"    > secrets/mail_password.txt
```

### 5. Démarrer l'application

```bash
docker compose up -d
```

| Service | Adresse |
|---------|---------|
| Application | http://localhost:8080 |
| phpMyAdmin | http://localhost:8081 |

Lors du premier démarrage, la base de données est initialisée automatiquement à partir de `db-init/schema.sql` (structure des tables et données de référence).

### 6. Créer un compte administrateur

```bash
docker compose exec web php scripts/creer_admin.php
```

Le script guide la saisie de l'identifiant, de l'adresse email et du mot de passe.

---

## Configuration

Les paramètres non sensibles sont définis dans le fichier `.env` (modèle disponible dans `.env.example`) :

| Variable | Description |
|----------|-------------|
| `APP_ENV`, `APP_DEBUG`, `APP_URL` | Environnement et URL de l'application |
| `MAIL_HOST`, `MAIL_PORT`, `MAIL_ENCRYPTION` | Serveur SMTP utilisé pour l'envoi des emails |
| `MAIL_FROM_ADDRESS`, `MAIL_FROM_NAME` | Expéditeur des emails |
| `DB_PORT`, `DB_CHARSET` | Paramètres de connexion à la base de données |
| `CONTACT_EMAIL` | Adresse de contact de l'association |
| `RATE_LIMIT_MAX_ATTEMPTS`, `RATE_LIMIT_WINDOW_SECONDS` | Limitation des tentatives de connexion |

Les identifiants sensibles (base de données et SMTP) sont fournis via les fichiers du dossier `secrets/` décrit à l'étape 4.

---

## Structure du projet

```
├── app/
│   ├── controleurs/    # Contrôleurs (logique applicative)
│   ├── models/         # Modèles (accès aux données)
│   ├── services/       # Services (email, PDF, upload de fichiers)
│   ├── validators/     # Validation des formulaires
│   ├── templates/      # Gabarits d'emails
│   └── vues/           # Vues (interface utilisateur)
├── config/             # Configuration (environnement, base, routes)
├── db-init/            # Schéma SQL d'initialisation
├── public/             # Racine web (point d'entrée, CSS, JS, images)
├── scripts/            # Scripts en ligne de commande
├── uploads/            # Fichiers téléversés (non versionnés)
├── docker-compose.yml
└── Dockerfile
```

---

## Scripts en ligne de commande

| Script | Description |
|--------|-------------|
| `scripts/creer_admin.php` | Création du compte administrateur (exécution en CLI uniquement) |
| `scripts/envoi_rappels_24h.php` | Envoi des rappels de créneaux 24 h à l'avance (à planifier via cron) |
| `scripts/alter_preference_poste.php` | Maintenance des préférences de poste |

---

## Équipe

Projet réalisé en équipe dans un cadre académique.