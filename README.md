# RoomBook API - GitHub Actions CI/CD

API de gestion de réservations de salles avec pipeline CI/CD complet GitHub Actions.

## 📋 Projet

Ce projet implémente tous les exercices du TP GitHub Actions :
- ✅ **Exercice 1** : Dépôt GitHub initialisé
- ✅ **Exercice 2** : Workflow minimal (bonjour.yml)
- ✅ **Exercice 3** : Build et tests Maven avec cache
- ✅ **Exercice 4** : Rapports de tests et résumés
- ✅ **Exercice 5** : Protection de branche avec checks
- ✅ **Exercice 6** : Matrice de build (Java 17/21, Ubuntu/Windows)
- ✅ **Exercice 7** : Artefacts (JAR, couverture JaCoCo)
- ✅ **Exercice 8** : Déploiement avec environnement et approbation
- ✅ **Exercice 9** : Publication Docker Hub avec secrets

## 🚀 Configuration GitHub

### 1. Créer le dépôt sur GitHub

```bash
# Initialiser Git et pousser le code
git init -b main
git add .
git commit -m "Projet RoomBook initial"
git remote add origin https://github.com/<votre-compte>/roombook-api.git
git push -u origin main
```

### 2. Configurer la protection de branche (Exercice 5)

Dans **Settings → Branches** :
1. Cliquez sur **Add branch protection rule**
2. Branch name pattern : `main`
3. Cochez :
   - ✅ Require a pull request before merging
   - ✅ Require status checks to pass before merging
4. Recherchez et sélectionnez le check **Build (ubuntu-latest, Java 17)**
5. Enregistrez

### 3. Créer l'environnement de déploiement (Exercice 8)

Dans **Settings → Environments** :
1. Créez l'environnement **recette**
2. Dans **Deployment protection rules** :
   - Cochez **Required reviewers**
   - Ajoutez-vous comme reviewer

### 4. Configurer Docker Hub (Exercice 9)

#### Sur hub.docker.com :
1. Allez dans **Account settings → Personal access tokens**
2. Créez un token avec droits **Read & Write**
3. Copiez le token

#### Sur GitHub (Settings → Secrets and variables → Actions) :
- **Onglet Variables** : créez `DOCKERHUB_USERNAME` = votre identifiant Docker Hub
- **Onglet Secrets** : créez `DOCKERHUB_TOKEN` = votre token Docker Hub

## 🏗️ Architecture du Workflow

```
push/PR sur main
    ↓
┌─────────────────────────┐
│   build (matrice)       │
│ • ubuntu-latest + Java 17│
│ • ubuntu-latest + Java 21│
│ • windows-latest + Java 17│
│ • windows-latest + Java 21│
└─────────────────────────┘
    ↓
┌─────────────────────────┐
│   package               │
│ • Couverture JaCoCo     │
│ • JAR artefact          │
└─────────────────────────┘
    ↓
┌──────────────┬──────────────────┐
│ deploy-recette│    docker       │
│ (avec approbation) │ (Docker Hub) │
└──────────────┴──────────────────┘
```

## 🛠️ Build local

```bash
# Compiler et tester
mvn clean verify

# Lancer l'application
java -jar target/roombook-api-1.0.0-SNAPSHOT.jar

# Ou avec Docker
docker build -t roombook-api .
docker run -p 8080:8080 roombook-api
```

## 📊 Rapports générés

- **Tests** : `target/surefire-reports/`
- **Couverture JaCoCo** : `target/site/jacoco/index.html`
- **JAR exécutable** : `target/roombook-api-1.0.0-SNAPSHOT.jar`

## 🔍 Vérifier le workflow

1. **Onglet Actions** : voir les exécutions en cours
2. **Pull Requests** : voir les checks de statut
3. **Environments** : historique des déploiements en recette
4. **Docker Hub** : images publiées avec tags `latest` et SHA du commit

## 📝 Notes importantes

### Workflow bonjour.yml (Exercice 2)
Le fichier `.github/workflows/bonjour.yml` est un workflow de démonstration. 
**Pour éviter de consommer des minutes GitHub**, il est recommandé de :
- Le supprimer, OU
- Retirer le trigger `push:` pour ne garder que `workflow_dispatch:`

### Protection de branche
Une fois configurée, vous ne pourrez plus pousser directement sur `main`. 
Workflow recommandé :
```bash
git switch -c feature/ma-fonctionnalite
# ... faire des modifications ...
git commit -am "Description"
git push -u origin feature/ma-fonctionnalite
# Puis créer une Pull Request sur GitHub
```

### Déploiement en recette
Le job `deploy-recette` :
- S'exécute uniquement sur la branche `main`
- Attend une approbation manuelle
- Simule un déploiement (dans un vrai projet, il copierait le JAR sur un serveur)

### Publication Docker
Le job `docker` :
- S'exécute uniquement sur la branche `main`
- Publie deux tags : `latest` et le SHA du commit
- Nécessite les variables/secrets Docker Hub configurés

## 🧪 Tester la protection de branche (Exercice 5)

```bash
# Créer une branche avec un bug volontaire
git switch -c fix/test-bug

# Dans src/main/java/com/example/roombook/model/Reservation.java
# Modifier la méthode chevauche() pour introduire un bug :
return salle.equals(autre.salle) && !debut.isAfter(autre.fin) && autre.debut.isBefore(fin);

git commit -am "Test protection: bug volontaire"
git push -u origin fix/test-bug
```

Ouvrez une PR sur GitHub : le check échouera et empêchera la fusion !

## 📦 Structure du projet

```
roombook-api/
├── .github/
│   └── workflows/
│       ├── bonjour.yml      # Exercice 2
│       └── ci.yml           # Exercices 3-9
├── src/
│   ├── main/java/com/example/roombook/
│   │   ├── RoomBookApplication.java
│   │   ├── controller/
│   │   │   └── RoomBookController.java
│   │   └── model/
│   │       ├── Reservation.java
│   │       └── Salle.java
│   ├── main/resources/
│   │   └── application.properties
│   └── test/java/com/example/roombook/model/
│       ├── ReservationTest.java
│       └── SalleTest.java
├── Dockerfile
├── pom.xml
└── README.md
```

## 🎯 Concepts GitHub Actions

| Concept | Description | Exemple |
|---------|-------------|---------|
| **Workflow** | Processus automatisé en YAML | `ci.yml` |
| **Job** | Ensemble d'étapes sur une machine | `build`, `package` |
| **Step** | Commande ou action | `mvn verify` |
| **Action** | Composant réutilisable | `actions/checkout@v4` |
| **Runner** | Machine d'exécution | `ubuntu-latest` |
| **Artifact** | Fichier produit conservé | JAR, rapports |
| **Matrix** | Tests multi-configurations | Java 17/21 × Ubuntu/Windows |
| **Environment** | Cible de déploiement | `recette` |

## 📚 Ressources

- [Documentation GitHub Actions](https://docs.github.com/en/actions)
- [Marketplace GitHub Actions](https://github.com/marketplace?type=actions)
- [Workflow syntax](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions)
