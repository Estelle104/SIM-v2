# Lancer le projet SIM en local

Le projet comprend un backend Spring Boot, un frontend Vue et une base PostgreSQL.
Pour le développement, lancez-les séparément.

## Prérequis

- Java 17
- Node.js 20.19 ou plus récent (ou 22.12 ou plus récent) et npm
- PostgreSQL

## 1. Préparer PostgreSQL

Créez une base de données nommée `sim`. Vérifiez ensuite que les paramètres de
connexion dans `Sim/src/main/resources/application.yml` correspondent à votre
installation PostgreSQL.

Pour une base neuve, chargez le schéma métier fourni dans `deploy/03-schema.sql`
depuis le dossier `SIM` :

```bash
psql -d sim -f deploy/03-schema.sql
```

Ce fichier crée les tables et les vues du projet : utilisez-le uniquement sur
une base vide.

## 2. Démarrer le backend

Dans un terminal, depuis `SIM/Sim` :

```bash
./mvnw spring-boot:run
```

Le backend écoute sur le port `8080`, avec le chemin de base `/sim`.

## 3. Démarrer le frontend

Dans un second terminal, depuis `SIM/SimWebapp` :

```bash
npm install
npm run dev
```

Ouvrez l’adresse indiquée par Vite, généralement <http://localhost:5173>.
Le frontend utilise par défaut le backend à `http://localhost:8080`.

## Arrêter le projet

Arrêtez chaque processus avec `Ctrl+C` dans son terminal.
