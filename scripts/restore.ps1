# Script de Restore — Base de datos Odoo
# Uso: .\scripts\restore.ps1 -archivoBackup "backups\dev_db_20260426_223000.sql"

param(
    [Parameter(Mandatory=$true)]
    [string]$archivoBackup
)

if (-not (Test-Path $archivoBackup)) {
    Write-Host "❌ Archivo no encontrado: $archivoBackup" -ForegroundColor Red
    exit 1
}

Write-Host "⚠️  ATENCIÓN: Esto reemplazará la base de datos actual." -ForegroundColor Yellow
$confirmacion = Read-Host "¿Deseas continuar? (s/n)"

if ($confirmacion -ne "s") {
    Write-Host "❌ Operación cancelada." -ForegroundColor Red
    exit 0
}

Write-Host "🔄 Restaurando base de datos desde: $archivoBackup" -ForegroundColor Cyan

try {
    # Cerrar conexiones activas
    docker compose exec -T db psql -U odoo -d postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'dev_db' AND pid <> pg_backend_pid();"
    
    # Eliminar y recrear la base de datos
    docker compose exec -T db psql -U odoo -d postgres -c "DROP DATABASE IF EXISTS dev_db;"
    docker compose exec -T db psql -U odoo -d postgres -c "CREATE DATABASE dev_db OWNER odoo;"
    
    # Restaurar
    Get-Content $archivoBackup | docker compose exec -T db psql -U odoo -d dev_db
    
    Write-Host "✅ Base de datos restaurada exitosamente." -ForegroundColor Green
    Write-Host "🔁 Reiniciando Odoo..." -ForegroundColor Cyan
    docker compose restart web
    Write-Host "✅ Odoo reiniciado." -ForegroundColor Green
} catch {
    Write-Host "❌ Error al restaurar: $_" -ForegroundColor Red
    exit 1
}
