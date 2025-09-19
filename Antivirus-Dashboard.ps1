Write-Host "=== DASHBOARD STATO ANTIVIRUS ===" -ForegroundColor Cyan

# 1. Stato Microsoft Defender
$defender = Get-CimInstance -Namespace "root\Microsoft\Windows\Defender" -Class "MSFT_MpComputerStatus"
Write-Host "[DEFENDER]" -ForegroundColor Yellow
Write-Host "Protezione Realtime: $($defender.RealTimeProtectionEnabled)"
Write-Host "Protezione Aggiornata: $($defender.AntivirusEnabled)"
Write-Host "Ultimo aggiornamento: $($defender.AntispywareSignatureLastUpdated)"

# 2. AV registrati in Security Center
$avList = Get-CimInstance -Namespace "root/SecurityCenter2" -Class "AntiVirusProduct"
Write-Host "[PRODOTTI REGISTRATI IN WSC]" -ForegroundColor Yellow

foreach ($av in $avList) {
    Write-Host "Nome: $($av.displayName)"
    Write-Host "Path: $($av.pathToSignedProductExe)"
    Write-Host "Stato: $($av.productState)"
    
    if (Test-Path $av.pathToSignedProductExe) {
        $sig = Get-AuthenticodeSignature -FilePath $av.pathToSignedProductExe
        Write-Host "Firma digitale: $($sig.Status)"
        
        if ($sig.Status -ne "Valid") {
            Write-Warning "⚠️  File eseguibile AV non trovato!"
        }
    }

    if ($av.displayName -like "*unknown*" -or $sig.SignerCertificate -eq $null) {
        Write-Warning "⚠️  Potenziale AV spoofato rilevato!"
    }
}

# 3. Task Scheduler con riferimenti sospetti
Write-Host "[TASK SCHEDULER - RIFERIMENTI SOSPETTI]" -ForegroundColor Yellow
$tasks = Get-ScheduledTask | Where-Object {
    $_.Actions.Execute -like "*defendsoft*" -or $_.Actions.Execute -like "*fakeav*" -or $_.TaskName -like "*AV*"
}

if ($tasks) {
    $tasks | Format-List TaskName, Actions
} else {
    Write-Host "Nessun task sospetto trovato."
}