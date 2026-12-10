foreach ($commandName in @('pdflatex', 'biber')) {
    if (-not (Get-Command $commandName -ErrorAction SilentlyContinue)) {
        throw "No se encontró '$commandName' en PATH. Instala MiKTeX y verifica su configuración."
    }
}

foreach ($fileName in @('main.tex', 'bibliography.bib', 'prepare_sql.py')) {
    if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot $fileName))) {
        throw "No se encontró el archivo requerido: $fileName"
    }
}

if (-not (Get-Command 'python' -ErrorAction SilentlyContinue)) {
    throw "No se encontró Python en PATH. Se requiere para integrar el informe SQL desde el DOCX."
}

function Invoke-BuildStep {
    param (
        [Parameter(Mandatory = $true)]
        [string] $CommandName,
        [Parameter(Mandatory = $true)]
        [string[]] $Arguments,
        [Parameter(Mandatory = $true)]
        [string] $Description
    )

    Write-Host "`n$Description"
    & $CommandName @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "'$CommandName' terminó con código $LASTEXITCODE."
    }
}

Push-Location -LiteralPath $PSScriptRoot
try {
    Invoke-BuildStep -CommandName 'python' -Arguments @('prepare_sql.py') -Description 'Integrando el documento SQL y sus capturas'
    Invoke-BuildStep -CommandName 'pdflatex' -Arguments @('-interaction=nonstopmode', '-halt-on-error', 'main.tex') -Description 'Generando referencias internas'
    Invoke-BuildStep -CommandName 'biber' -Arguments @('main') -Description 'Procesando citas y bibliografía'
    Invoke-BuildStep -CommandName 'pdflatex' -Arguments @('-interaction=nonstopmode', '-halt-on-error', 'main.tex') -Description 'Actualizando citas y bibliografía'
    Invoke-BuildStep -CommandName 'pdflatex' -Arguments @('-interaction=nonstopmode', '-halt-on-error', 'main.tex') -Description 'Actualizando índice y referencias finales'
}
finally {
    Pop-Location
}

Write-Host "`nDocumento generado: $(Join-Path $PSScriptRoot 'main.pdf')"