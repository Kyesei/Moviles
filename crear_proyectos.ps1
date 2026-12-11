param(
    [switch]$Actualizar
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
$origenRaiz = Join-Path $raiz 'plantillas_fuente'
$reposRaiz = Join-Path $raiz 'repos'

# El script no configura la instalación de Flutter: cada computadora tiene
# su propia ruta del SDK. Primero comprueba que Flutter esté disponible en PATH.
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw @'
No se encontró el comando flutter.
Instala Flutter y agrega la carpeta flutter\bin a la variable PATH de esta computadora.
Después cierra y vuelve a abrir PowerShell y verifica con: flutter doctor -v
Consulta CONFIGURACION_FLUTTER.md para ver los pasos en Windows y macOS.
'@
}

if (-not (Test-Path $origenRaiz)) {
    throw "No existe la carpeta de plantillas: $origenRaiz"
}

New-Item -ItemType Directory -Force -Path $reposRaiz | Out-Null
$proyectos = @(
    'catalog_endpoint_app',
    'catalog_favorites_app',
    'catalog_offline_app',
    'catalog_onboarding_app'
)
$marcaTiempo = Get-Date -Format 'yyyyMMdd_HHmmss'
$respaldosRaiz = Join-Path $raiz "respaldos_$marcaTiempo"

foreach ($proyecto in $proyectos) {
    Write-Host "`n================ $proyecto ================" -ForegroundColor Cyan

    $rutaProyecto = Join-Path $reposRaiz $proyecto
    $rutaOrigen = Join-Path $origenRaiz $proyecto

    if (-not (Test-Path (Join-Path $rutaOrigen 'pubspec.yaml'))) {
        throw "No se encontró pubspec.yaml en la plantilla $rutaOrigen"
    }

    $yaExiste = Test-Path (Join-Path $rutaProyecto 'pubspec.yaml')

    if ($yaExiste -and -not $Actualizar) {
        Write-Host "Se omite $proyecto porque ya existe. Para actualizarlo usa: .\crear_proyectos.ps1 -Actualizar" -ForegroundColor Yellow
        continue
    }

    if (-not $yaExiste) {
        # Genera las carpetas de plataforma disponibles desde la computadora actual.
        # En Windows creamos Android, Web y Windows; iOS se agrega desde una Mac.
        flutter create --project-name $proyecto --platforms=android,web,windows $rutaProyecto
        if ($LASTEXITCODE -ne 0) {
            throw "flutter create falló para $proyecto"
        }
    }
    else {
        # Antes de actualizar una plantilla existente, conserva los archivos editables.
        $rutaRespaldo = Join-Path (Join-Path $respaldosRaiz $proyecto) 'proyecto'
        New-Item -ItemType Directory -Force -Path $rutaRespaldo | Out-Null
        foreach ($elemento in @('lib', 'test', 'pubspec.yaml', 'README.md')) {
            $rutaElemento = Join-Path $rutaProyecto $elemento
            if (Test-Path $rutaElemento) {
                Copy-Item -Path $rutaElemento -Destination $rutaRespaldo -Recurse -Force
            }
        }
        Write-Host "Respaldo creado en: $rutaRespaldo" -ForegroundColor Yellow
    }

    # Sustituye únicamente el código Dart, las dependencias y la guía.
    # Conserva las carpetas nativas android/, web/ y windows/ ya generadas.
    $rutaLibDestino = Join-Path $rutaProyecto 'lib'
    if (Test-Path $rutaLibDestino) {
        Remove-Item $rutaLibDestino -Recurse -Force
    }
    Copy-Item -Path (Join-Path $rutaOrigen 'lib') -Destination $rutaProyecto -Recurse -Force
    Copy-Item -Path (Join-Path $rutaOrigen 'pubspec.yaml') -Destination $rutaProyecto -Force
    Copy-Item -Path (Join-Path $rutaOrigen 'README.md') -Destination $rutaProyecto -Force

    # El widget_test.dart predeterminado de Flutter prueba una clase MyApp que
    # no pertenece a estas plantillas. Se quita para evitar un test de ejemplo roto.
    $rutaTest = Join-Path $rutaProyecto 'test'
    if (Test-Path $rutaTest) {
        Remove-Item $rutaTest -Recurse -Force
    }

    Push-Location $rutaProyecto
    try {
        flutter pub get
        if ($LASTEXITCODE -ne 0) {
            throw "flutter pub get falló para $proyecto"
        }
        flutter analyze
        if ($LASTEXITCODE -ne 0) {
            Write-Host "flutter analyze devolvió observaciones en $proyecto. Revisa si son de nivel info, warning o error." -ForegroundColor Yellow
        }
    }
    finally {
        Pop-Location
    }

    Write-Host "Plantilla preparada: $rutaProyecto" -ForegroundColor Green
}

Write-Host "`nProceso terminado." -ForegroundColor Green
if ($Actualizar) {
    Write-Host "Los archivos previos de lib/, test/, pubspec.yaml y README.md se guardaron en: $respaldosRaiz" -ForegroundColor Yellow
}
Write-Host 'Abre cada carpeta de repos/ como un proyecto independiente en VS Code.'
