# diagnostico-archivos.ps1 - Verificacion de archivos JS y HTML

$archivos = @(
    "01-tipos/01-variables.js",
    "01-tipos/02-primitivos.js",
    "01-tipos/03-constantes.js",
    "01-tipos/04-tipado-dinamico.js",
    "01-tipos/05-comentarios.js",
    "01-tipos/06-objetos.js",
    "01-tipos/07-array.js",
    "01-tipos/08-funciones.js",
    "diagnostico.js",
    "index.html"
)

Write-Host ""
Write-Host "=== Diagnostico de archivos en el proyecto ==="
Write-Host ""

foreach ($archivo in $archivos) {
    $ruta = Join-Path $PSScriptRoot $archivo

    if (Test-Path $ruta) {
        $info = Get-Item $ruta
        $tamano = $info.Length
        $fecha = $info.LastWriteTime.ToString("yyyy-MM-dd HH:mm")

        if ($tamano -gt 0) {
            Write-Host "$archivo - OK ($tamano bytes, modificado: $fecha)" -ForegroundColor Green
        } else {
            Write-Host "$archivo - Existe pero esta vacio" -ForegroundColor Yellow
        }
    } else {
        Write-Host "$archivo - No encontrado" -ForegroundColor Red
    }
}
