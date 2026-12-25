# Guide interactif de configuration GitHub

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "    📚 GUIDE DE CONFIGURATION GITHUB ACTIONS" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

$repoUrl = "https://github.com/fatima-dev2004/roombook-api"

function Show-Step {
    param($numero, $titre, $instructions)
    Write-Host ""
    Write-Host "[$numero] $titre" -ForegroundColor Yellow
    Write-Host "─────────────────────────────────────────────────────" -ForegroundColor Gray
    foreach ($instruction in $instructions) {
        Write-Host "  $instruction"
    }
}

# Étape 1
Show-Step "1" "VÉRIFIER LES WORKFLOWS" @(
    "→ Ouvrez: $repoUrl/actions"
    "→ Vérifiez que 'CI RoomBook' s'exécute"
    "→ Les 4 jobs de la matrice devraient être visibles"
    ""
    "✅ Appuyez sur Entrée quand c'est fait..."
)
Read-Host

# Étape 2
Show-Step "2" "PROTÉGER LA BRANCHE MAIN" @(
    "→ Allez dans: $repoUrl/settings/branches"
    "→ Cliquez sur 'Add branch protection rule'"
    "→ Branch name pattern: main"
    "→ Cochez: ☑ Require a pull request before merging"
    "→ Cochez: ☑ Require status checks to pass"
    "→ Recherchez et sélectionnez: 'Build (ubuntu-latest, Java 17)'"
    "→ Cliquez sur 'Create'"
    ""
    "✅ Appuyez sur Entrée quand c'est fait..."
)
Read-Host

# Étape 3
Show-Step "3" "CRÉER L'ENVIRONNEMENT RECETTE" @(
    "→ Allez dans: $repoUrl/settings/environments"
    "→ Cliquez sur 'New environment'"
    "→ Nom: recette"
    "→ Cliquez sur 'Configure environment'"
    "→ Cochez: ☑ Required reviewers"
    "→ Ajoutez-vous comme reviewer"
    "→ Cliquez sur 'Save protection rules'"
    ""
    "✅ Appuyez sur Entrée quand c'est fait..."
)
Read-Host

# Étape 4
Show-Step "4" "CONFIGURER DOCKER HUB (optionnel)" @(
    "A. Créer un token Docker Hub:"
    "   → Allez sur: https://hub.docker.com"
    "   → Account Settings → Security → Personal Access Tokens"
    "   → Generate New Token (permissions: Read & Write)"
    "   → COPIEZ LE TOKEN"
    ""
    "B. Ajouter les secrets GitHub:"
    "   → Allez dans: $repoUrl/settings/secrets/actions"
    "   → Onglet Variables: Créez 'DOCKERHUB_USERNAME'"
    "   → Onglet Secrets: Créez 'DOCKERHUB_TOKEN' (collez le token)"
    ""
    "✅ Appuyez sur Entrée quand c'est fait (ou Ctrl+C pour passer)..."
)
Read-Host

# Étape 5
Show-Step "5" "TESTER AVEC UNE PULL REQUEST" @(
    "→ Dans le terminal, exécutez: .\scripts\test-pr-bug.ps1"
    "→ Ou manuellement:"
    "   git switch -c test/bug-volontaire"
    "   # Introduire un bug dans Reservation.java"
    "   git commit -am 'Test: bug volontaire'"
    "   git push -u origin test/bug-volontaire"
    ""
    "→ Sur GitHub, créez la Pull Request"
    "→ Observez que le check échoue ❌"
    "→ Le bouton Merge est désactivé 🚫"
    ""
    "✅ Appuyez sur Entrée quand vous avez créé la PR..."
)
Read-Host

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host "    ✅ CONFIGURATION TERMINÉE !" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "📊 Vérifications finales:" -ForegroundColor Cyan
Write-Host "  → Actions: $repoUrl/actions"
Write-Host "  → Pull Requests: $repoUrl/pulls"
Write-Host "  → Environments: $repoUrl/deployments"
Write-Host ""
Write-Host "🎉 Vous avez complété le TP GitHub Actions !" -ForegroundColor Yellow
