# Script pour corriger le bug introduit

Write-Host "🔧 Correction du bug..." -ForegroundColor Cyan

$fichier = "src/main/java/com/example/roombook/model/Reservation.java"

# Restaurer depuis la backup si elle existe
if (Test-Path "$fichier.backup") {
    Copy-Item "$fichier.backup" $fichier
    Remove-Item "$fichier.backup"
    Write-Host "✅ Bug corrigé (restauré depuis backup)" -ForegroundColor Green
} else {
    # Sinon, corriger manuellement
    $contenu = Get-Content $fichier -Raw
    $contenuCorrige = $contenu -replace '!debut\.isAfter\(autre\.fin\)', 'debut.isBefore(autre.fin)'
    Set-Content $fichier $contenuCorrige
    Write-Host "✅ Bug corrigé" -ForegroundColor Green
}

Write-Host ""
Write-Host "📝 Prochaines étapes :" -ForegroundColor Yellow
Write-Host "1. Vérifiez le fichier corrigé: git diff"
Write-Host "2. Commitez: git commit -am 'Fix: correction du bug'"
Write-Host "3. Poussez: git push"
Write-Host "4. Sur GitHub, le check devrait passer au vert ✅"
