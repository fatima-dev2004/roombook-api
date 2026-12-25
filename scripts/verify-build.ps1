# Script pour vérifier que le build local fonctionne

Write-Host "🔨 Vérification du build Maven local..." -ForegroundColor Cyan
Write-Host ""

# Vérifier Java
Write-Host "1️⃣ Vérification de Java..." -ForegroundColor Yellow
java -version
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Java n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Java OK" -ForegroundColor Green
Write-Host ""

# Vérifier Maven
Write-Host "2️⃣ Vérification de Maven..." -ForegroundColor Yellow
mvn -v
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Maven n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Maven OK" -ForegroundColor Green
Write-Host ""

# Build et tests
Write-Host "3️⃣ Build et tests..." -ForegroundColor Yellow
mvn clean verify -B -ntp

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ BUILD RÉUSSI !" -ForegroundColor Green
    Write-Host ""
    Write-Host "📦 Artefacts générés:" -ForegroundColor Cyan
    Write-Host "  → JAR: target\roombook-api-1.0.0-SNAPSHOT.jar"
    Write-Host "  → Tests: target\surefire-reports\"
    Write-Host "  → Couverture: target\site\jacoco\index.html"
    Write-Host ""
    
    # Afficher la couverture si disponible
    if (Test-Path "target\site\jacoco\jacoco.csv") {
        Write-Host "📊 Couverture de code:" -ForegroundColor Cyan
        $couverture = Import-Csv "target\site\jacoco\jacoco.csv"
        $totalMissed = ($couverture | Measure-Object -Property LINE_MISSED -Sum).Sum
        $totalCovered = ($couverture | Measure-Object -Property LINE_COVERED -Sum).Sum
        $total = $totalMissed + $totalCovered
        if ($total -gt 0) {
            $percentage = [math]::Round(($totalCovered / $total) * 100, 1)
            Write-Host "  → $percentage% des lignes couvertes" -ForegroundColor Green
        }
    }
    
    Write-Host ""
    Write-Host "🚀 Prochaine étape: Pousser sur GitHub !" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "❌ BUILD ÉCHOUÉ" -ForegroundColor Red
    Write-Host "Vérifiez les erreurs ci-dessus" -ForegroundColor Red
    exit 1
}
