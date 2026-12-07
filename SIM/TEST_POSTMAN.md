# Tester l'API SIM avec Postman

## 1. Démarrer l'application

Démarrez PostgreSQL et le backend comme indiqué dans [DEMARRAGE.md](./DEMARRAGE.md).
Le frontend n'est pas nécessaire pour tester l'API.

Dans Postman, créez un environnement contenant :

| Variable | Valeur locale |
|---|---|
| `baseUrl` | `http://localhost:8080/sim` |
| `jwt` | laisser vide avant la connexion |

## 2. Se connecter et récupérer un jeton

Créez une requête :

- Méthode : `POST`
- URL : `{{baseUrl}}/auth/login`
- En-tête : `Content-Type: application/json`
- Body → **raw** → **JSON** :

```json
{
  "username": "VOTRE_UTILISATEUR",
  "password": "VOTRE_MOT_DE_PASSE"
}
```

Utilisez un compte de test déjà présent dans votre base. En cas de succès,
la réponse contient le jeton JWT dans le champ `data`.

Dans l'onglet **Scripts > Post-response** de cette requête, ajoutez ce script
pour enregistrer automatiquement le jeton dans l'environnement :

```javascript
const body = pm.response.json();

pm.test("Connexion réussie", function () {
  pm.response.to.have.status(200);
  pm.expect(body.data).to.be.a("string").and.not.empty;
});

if (body.data) {
  pm.environment.set("jwt", body.data);
}
```

## 3. Configurer l'authentification Postman

Sur la collection, ouvrez **Authorization** et choisissez **Bearer Token**.
Dans le champ **Token**, indiquez `{{jwt}}`. Les requêtes protégées de la
collection utiliseront alors automatiquement le jeton.

Les autres routes nécessitent un compte autorisé. Le jeton peut être invalidé
avec `POST {{baseUrl}}/auth/logout`, puis il faudra se reconnecter.

## 4. Tester une lecture

Exemple : lister les secteurs.

- Méthode : `GET`
- URL : `{{baseUrl}}/secteurs?page=0&size=10&sortParam=id,asc`
- Authorization : héritée de la collection

Les listes sont paginées. Les paramètres habituels sont `page` (index à partir
de 0), `size` et `sortParam` (par exemple `id,asc`). Une base vide peut renvoyer
une erreur « ressource introuvable » au lieu d'une liste vide.

Les réponses suivent généralement cette structure :

```json
{
  "status": 200,
  "message": "...",
  "returnCode": 1,
  "data": {},
  "errors": null,
  "timestamp": "..."
}
```

`data` contient la ressource ou la page. Pour un succès, `returnCode` vaut `1` ;
pour une erreur, il vaut `0` et les détails sont dans `errors`.

## 5. Tester une création, une lecture et une suppression

Pour tester les écritures, utilisez de préférence une base de développement et
des données de test. L'exemple ci-dessous crée un secteur ; `libele` doit être
unique.

### Créer un secteur

- Méthode : `POST`
- URL : `{{baseUrl}}/secteurs`
- En-têtes : `Content-Type: application/json`
- Body → **raw** → **JSON** :

```json
{
  "libele": "Secteur Postman",
  "description": "Donnée de test"
}
```

Dans **Scripts > Post-response**, vous pouvez enregistrer son identifiant :

```javascript
const body = pm.response.json();

if (body.data && body.data.id) {
  pm.environment.set("secteurId", body.data.id);
}
```

### Lire le secteur créé

- Méthode : `GET`
- URL : `{{baseUrl}}/secteurs/{{secteurId}}`

### Supprimer la donnée de test

- Méthode : `DELETE`
- URL : `{{baseUrl}}/secteurs/{{secteurId}}`

Pour modifier une ressource existante, utilisez
`PUT {{baseUrl}}/secteurs/{{secteurId}}` avec le JSON correspondant au modèle.
Consultez la documentation OpenAPI pour vérifier les champs et contraintes avant
d'envoyer une création ou une modification.

## 6. Autres routes à tester

Les ressources CRUD principales comprennent notamment :

`/offres`, `/membres`, `/secteurs`, `/activites`, `/activitesmembres`,
`/sujets`, `/sujetsmembres`, `/rendezvous`, `/statuts`, `/statutoffres`,
`/statutrendezvous`, `/typeoffres`, `/ciblesoffres`, `/histooffres` et
`/choixhorairedemandeurs`.

Selon la ressource, les opérations habituelles sont `GET` pour lister,
`GET /{id}`, `POST`, `PUT /{id}`, `DELETE /{id}`, `POST /search` et
`POST /export/csv`. Les routes `/vrendezvous...` correspondent à des vues et
servent à consulter des données ; elles n'offrent pas toutes les opérations
d'écriture.

La documentation interactive est disponible sur
<http://localhost:8080/sim/swagger-ui/index.html>. Authentifiez-vous avec le
bouton **Authorize** et le jeton obtenu à l'étape 2. La spécification OpenAPI
est à <http://localhost:8080/sim/v3/api-docs>.

## 7. Résultats courants

- `200` ou `201` : requête réussie ; vérifiez aussi `returnCode` et `data`.
- `400` : données manquantes, invalides ou contrainte métier non respectée.
- `401` : identifiants invalides, jeton absent/expiré ou jeton déconnecté.
- `403` : compte non autorisé.
- `404` : ressource absente ou liste sans résultat.
- `5xx` : vérifiez les logs du backend et la connexion PostgreSQL.
