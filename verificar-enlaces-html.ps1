# verificar-enlaces-html.ps1 - Validación cruzada entre HTML y archivos reales

$archivoHTML = Join-Path $PSScriptRoot "index.html"
$archivosReferenciados = @()

# Extraer rutas de <script src="...">
if (Test-Path $archivoHTML) {
    $contenidoHTML = Get-Content $archivoHTML
    foreach ($linea in $contenidoHTML) {
        if ($linea -match '<script\s+src\s*=\s*["'']([^"'']+)["'']') {
            $ruta = $matches[1]
            $archivosReferenciados += $ruta
        }
    }
} else {
    Write-Host "index.html no encontrado." -ForegroundColor Red
    exit
}

Write-Host "`n=== Verificación de enlaces en index.html ===`n"

foreach ($archivo in $archivosReferenciados) {
    $rutaCompleta = Join-Path $PSScriptRoot $archivo
    if (Test-Path $rutaCompleta) {
        $tamano = (Get-Item $rutaCompleta).Length
        if ($tamano -gt 0) {
            Write-Host "$archivo - OK (enlazado y con contenido)" -ForegroundColor Green
        } else {
            Write-Host "$archivo - Enlazado pero vacío" -ForegroundColor Yellow
        }
    } else {
        Write-Host "$archivo - Enlazado pero NO existe" -ForegroundColor Red
    }
}

Write-Host "`n=== Archivos existentes no enlazados ===`n"

# Buscar archivos .js en el proyecto que no están enlazados
$archivosLocales = Get-ChildItem -Recurse -Filter *.js | ForEach-Object { $_.FullName.Replace($PSScriptRoot + "\", "") }

foreach ($archivoLocal in $archivosLocales) {
    if (-not ($archivosReferenciados -contains $archivoLocal)) {
        Write-Host "$archivoLocal - Existe pero no está enlazado en index.html" -ForegroundColor Cyan
    }
}
