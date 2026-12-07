# Portfolio Junior — BM Finance

Site web de gestion de patrimoine développé lors de mon apprentissage du développement web.
Front-office public (articles, pages, contact) et back-office sécurisé (gestion des articles, pages, partenaires et profils d'investissement).

## Stack technique

- **PHP 8+** — architecture MVC écrite à la main (pas de framework)
- **Twig** — moteur de templates
- **MySQL** — base de données (PDO, requêtes préparées)
- **Composer** — autoload PSR-4 et dépendances

## Structure du projet

```
public/                 Point d'entrée (index.php), assets CSS/JS/img
src/Controller/         Contrôleurs frontend et backend
src/Model/Entity/       Entités (Article, Page, User, ...)
src/Model/Manager/      Couche métier
src/Model/Repository/   Accès aux données (requêtes préparées)
src/tools/              Router, Database, Token CSRF, ReCaptcha
templates/              Vues Twig (Frontend / Backend)
```

## Installation locale

Prérequis : PHP 8+, Composer, MySQL.

```bash
# 1. Dépendances
composer install

# 2. Base de données
#    Créer une base "bmfinance" puis importer le jeu de données de démonstration :
mysql -u root -p < bmfinance-demo.sql

# 3. Lancer le serveur
php -S localhost:8000 -t public
```

Ouvrir http://localhost:8000/

### Configuration

Les identifiants de base de données sont lus depuis les variables d'environnement
`DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`. Par défaut : `localhost`, `bmfinance`, `root`, sans mot de passe.

Compte de démonstration (backend) : `demo@bmfinance.local` / `demo1234` — à changer avant toute mise en ligne.

## Lancement avec Docker

```bash
docker compose up -d --build
```

Un service MySQL est démarré et initialisé automatiquement avec `bmfinance-demo.sql`.
Le site est disponible sur http://localhost:8080/

## Screenshots

| Front-office | Back-office |
| --- | --- |
| ![Accueil](screenshots/home.png) | ![Tableau de bord](screenshots/dashboard.png) |

> Captures à ajouter.
