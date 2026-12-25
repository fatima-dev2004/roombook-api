# Script pour créer une branche avec un bug volontaire (Exercice 5)

Write-Host "🔧 Création d'une branche de test avec bug volontaire..." -ForegroundColor Cyan

# Créer et basculer sur la branche
git switch -c test/bug-volontaire

# Sauvegarder le fichier original
$fichier = "src/main/java/com/example/roombook/model/Reservation.java"
Copy-Item $fichier "$fichier.backup"

# Lire le contenu
$contenu = Get-Content $fichier -Raw

# Introduire le bug (remplacer debut.isBefore par !debut.isAfter)
$contenuBugge = $contenu -replace 'debut\.isBefore\(autre\.fin\)', '!debut.isAfter(autre.fin)'

# Écrire le fichier modifié
Set-Content $fichier $contenuBugge

Write-Host "✅ Bug introduit dans Reservation.java" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Prochaines étapes :" -ForegroundColor Yellow
Write-Host "1. Vérifiez le fichier modifié"
Write-Host "2. Exécutez: git diff $fichier"
Write-Host "3. Commitez: git commit -am 'Test: bug volontaire'"
Write-Host "4. Poussez: git push -u origin test/bug-volontaire"
Write-Host "5. Créez une Pull Request sur GitHub"
Write-Host ""
Write-Host "Pour annuler: git switch main; git branch -D test/bug-volontaire" -ForegroundColor Gray
