# Script de Backup — Base de datos Odoo
# Uso: .\scripts\backup.ps1

$fecha = Get-Date -Format "yyyyMMdd_HHmmss"
$archivo = "backups\dev_db_$fecha.sql"

Write-Host "🔄 Iniciando backup de la base de datos..." -ForegroundColor Cyan

try {
    docker compose exec -T db pg_dump -U odoo dev_db > $archivo
    $tamano = (Get-Item $archivo).Length / 1KB
    Write-Host "✅ Backup creado exitosamente: $archivo ($([math]::Round($tamano, 2)) KB)" -ForegroundColor Green
} catch {
    Write-Host "❌ Error al crear el backup: $_" -ForegroundColor Red
    exit 1
}
