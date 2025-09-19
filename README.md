# Antivirus Dashboard

Questo script PowerShell permette di visualizzare lo stato degli antivirus installati sul sistema e rilevare eventuali task sospetti nel Task Scheduler.

## Funzionalità

1. Controlla lo stato di Microsoft Defender.
2. Mostra tutti gli antivirus registrati in Security Center con lo stato della firma digitale.
3. Elenca task schedulati sospetti che potrebbero indicare AV falsi o malware.

## Requisiti

- Windows 10 o successivo.
- Permessi di amministratore per leggere informazioni di sistema.

## Uso

Aprire PowerShell come amministratore e lanciare:

```powershell
.\Antivirus-Dashboard.ps1
```