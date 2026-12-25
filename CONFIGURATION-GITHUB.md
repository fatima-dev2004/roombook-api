# 📋 Configuration GitHub - Checklist Interactive

## 🎯 Vue d'ensemble

Vous devez configurer 4 choses sur GitHub pour compléter le TP :

| Étape | Objectif | Temps |
|-------|----------|-------|
| 1️⃣ | Vérifier les workflows | 2 min |
| 2️⃣ | Protéger la branche `main` | 3 min |
| 3️⃣ | Créer l'environnement `recette` | 2 min |
| 4️⃣ | Configurer Docker Hub | 5 min |
| 5️⃣ | Tester avec une Pull Request | 10 min |

**Temps total : ~20 minutes**

---

## 1️⃣ VÉRIFIER LES WORKFLOWS

### ✅ À faire maintenant :

1. Ouvrez : https://github.com/fatima-dev2004/roombook-api/actions
2. Vous devriez voir "CI RoomBook" en cours d'exécution
3. Cliquez dessus pour voir les 4 jobs de la matrice :
   - Build (ubuntu-latest, Java 17)
   - Build (ubuntu-latest, Java 21)
   - Build (windows-latest, Java 17)
   - Build (windows-latest, Java 21)

### ✅ Résultat attendu :

- [ ] Les 4 builds passent au vert ✅
- [ ] Le job "package" s'exécute après
- [ ] Les jobs "deploy-recette" et "docker" sont ignorés (pas sur main)

**⚠️ Si ça échoue** : Vérifiez les logs pour voir l'erreur

---

## 2️⃣ PROTÉGER LA BRANCHE `main`

### ✅ À faire maintenant :

1. Allez dans : https://github.com/fatima-dev2004/roombook-api/settings/branches
2. Cliquez sur **"Add branch protection rule"**
3. Remplissez :
   ```
   Branch name pattern: main
   ```
4. Cochez ces options :
   - ☑️ **Require a pull request before merging**
   - ☑️ **Require status checks to pass before merging**
5. Dans la barre de recherche des status checks, tapez : `Build`
6. Sélectionnez : **Build (ubuntu-latest, Java 17)**
7. Cliquez sur **"Create"**

### ✅ Résultat attendu :

- [ ] Un push direct sur `main` est refusé
- [ ] Les PRs nécessitent que le check "Build" passe

**Test rapide** :
```powershell
# Essayez (devrait être refusé) :
git push origin main
# Message attendu : "protected branch hook declined"
```

---

## 3️⃣ CRÉER L'ENVIRONNEMENT `recette`

### ✅ À faire maintenant :

1. Allez dans : https://github.com/fatima-dev2004/roombook-api/settings/environments
2. Cliquez sur **"New environment"**
3. Nom : `recette`
4. Cliquez sur **"Configure environment"**
5. Cochez : ☑️ **Required reviewers**
6. Ajoutez votre nom (fatima-dev2004) dans la liste
7. Cliquez sur **"Save protection rules"**

### ✅ Résultat attendu :

- [ ] L'environnement "recette" apparaît dans la liste
- [ ] Sur un push sur `main`, le job `deploy-recette` attendra votre approbation

---

## 4️⃣ CONFIGURER DOCKER HUB (Optionnel)

### A. Créer un token Docker Hub

1. Allez sur : https://hub.docker.com
2. Connectez-vous
3. Allez dans : **Account Settings** → **Security** → **Personal Access Tokens**
4. Cliquez sur **"Generate New Token"**
   - Description : `GitHub Actions roombook-api`
   - Permissions : **Read & Write**
5. Cliquez sur **"Generate"**
6. **⚠️ COPIEZ LE TOKEN** (il ne sera plus visible après)

### B. Ajouter sur GitHub

1. Allez dans : https://github.com/fatima-dev2004/roombook-api/settings/secrets/actions

2. **Onglet "Variables"** :
   - Cliquez sur **"New repository variable"**
   - Name : `DOCKERHUB_USERNAME`
   - Value : `votre-username-dockerhub`
   - Cliquez sur **"Add variable"**

3. **Onglet "Secrets"** :
   - Cliquez sur **"New repository secret"**
   - Name : `DOCKERHUB_TOKEN`
   - Value : *Collez le token*
   - Cliquez sur **"Add secret"**

### ✅ Résultat attendu :

- [ ] Variable `DOCKERHUB_USERNAME` créée
- [ ] Secret `DOCKERHUB_TOKEN` créé (masqué)
- [ ] Sur un push sur `main`, le job `docker` publiera l'image

---

## 5️⃣ TESTER AVEC UNE PULL REQUEST

### Option A : Avec le script automatique

```powershell
# 1. Créer une branche avec bug
.\scripts\test-pr-bug.ps1

# 2. Commiter et pousser
git commit -am "Test: bug volontaire"
git push -u origin test/bug-volontaire

# 3. Sur GitHub, créer la Pull Request
# → Le check échouera ❌
# → Le bouton Merge sera désactivé 🚫

# 4. Corriger le bug
.\scripts\fix-bug.ps1
git commit -am "Fix: correction du bug"
git push

# 5. Sur GitHub, le check passe au vert ✅
# → Le bouton Merge devient disponible
```

### Option B : Manuellement

```powershell
# 1. Créer une branche
git switch -c test/bug-volontaire

# 2. Modifier src/main/java/com/example/roombook/model/Reservation.java
# Ligne 48 : Remplacez
#   debut.isBefore(autre.fin)
# par
#   !debut.isAfter(autre.fin)

# 3. Commiter et pousser
git commit -am "Test: bug volontaire"
git push -u origin test/bug-volontaire

# 4. Créer la PR sur GitHub
# 5. Observer l'échec
# 6. Corriger et pousser
```

### ✅ Résultat attendu :

- [ ] PR créée avec check qui échoue ❌
- [ ] Bouton Merge désactivé
- [ ] Après correction, check passe ✅
- [ ] Bouton Merge disponible
- [ ] PR fusionnée avec succès

---

## 🎉 CHECKLIST FINALE

Cochez tout ce qui est fait :

### Configuration GitHub :
- [ ] Les workflows s'exécutent dans Actions
- [ ] La branche `main` est protégée
- [ ] L'environnement `recette` existe
- [ ] Les secrets Docker Hub sont configurés (optionnel)

### Tests fonctionnels :
- [ ] Les 4 builds de la matrice passent
- [ ] Le job `package` génère les artefacts
- [ ] Le job `deploy-recette` attend une approbation (sur main)
- [ ] Le job `docker` publie l'image (sur main)
- [ ] Une PR avec bug a été bloquée puis corrigée

### Artefacts disponibles :
- [ ] JAR téléchargeable depuis Actions
- [ ] Rapport de couverture JaCoCo disponible
- [ ] Résumé des tests visible dans Actions
- [ ] Image Docker publiée sur Docker Hub

---

## 🛠️ Scripts disponibles

Dans le dossier `scripts/` :

| Script | Description |
|--------|-------------|
| `setup-guide.ps1` | Guide interactif étape par étape |
| `verify-build.ps1` | Vérifier le build Maven local |
| `test-pr-bug.ps1` | Créer une branche avec bug |
| `fix-bug.ps1` | Corriger le bug introduit |

**Exécution** :
```powershell
.\scripts\setup-guide.ps1
```

---

## 📚 Liens utiles

- **Repo** : https://github.com/fatima-dev2004/roombook-api
- **Actions** : https://github.com/fatima-dev2004/roombook-api/actions
- **Settings** : https://github.com/fatima-dev2004/roombook-api/settings
- **Docker Hub** : https://hub.docker.com

---

## ❓ Besoin d'aide ?

Si vous rencontrez un problème :

1. Vérifiez les logs dans l'onglet **Actions**
2. Consultez le fichier `README.md` (section Dépannage)
3. Vérifiez que tous les fichiers sont bien poussés sur GitHub
4. Assurez-vous d'avoir Maven et Java installés localement

**Test local avant de pousser** :
```powershell
.\scripts\verify-build.ps1
```

Bon courage ! 🚀
