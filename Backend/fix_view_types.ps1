# PowerShell script to fix Laravel View.php return type compatibility issues for PHP 8.2

$viewFile = "vendor\laravel\framework\src\Illuminate\View\View.php"
$filePath = Join-Path $PSScriptRoot $viewFile

Write-Host "Starting Laravel View.php return type fixes for PHP 8.2 compatibility..." -ForegroundColor Green

if (Test-Path $filePath) {
    Write-Host "Processing: $viewFile" -ForegroundColor Yellow
    
    $content = Get-Content $filePath -Raw
    $modified = $false
    
    # Fix offsetSet method
    if ($content -match "public function offsetSet\(\`$key, \`$value\)") {
        $content = $content -replace "public function offsetSet\(\`$key, \`$value\)", "public function offsetSet(`$key, `$value): void"
        $modified = $true
        Write-Host "  - Fixed offsetSet method" -ForegroundColor Cyan
    }
    
    # Fix offsetUnset method  
    if ($content -match "public function offsetUnset\(\`$key\)") {
        $content = $content -replace "public function offsetUnset\(\`$key\)", "public function offsetUnset(`$key): void"
        $modified = $true
        Write-Host "  - Fixed offsetUnset method" -ForegroundColor Cyan
    }
    
    # Fix offsetExists method
    if ($content -match "public function offsetExists\(\`$key\)") {
        $content = $content -replace "public function offsetExists\(\`$key\)", "public function offsetExists(`$key): bool"
        $modified = $true
        Write-Host "  - Fixed offsetExists method" -ForegroundColor Cyan
    }
    
    if ($modified) {
        Set-Content $filePath $content -NoNewline
        Write-Host "  ✓ File updated successfully" -ForegroundColor Green
    } else {
        Write-Host "  - No changes needed" -ForegroundColor Gray
    }
} else {
    Write-Host "File not found: $viewFile" -ForegroundColor Red
}

Write-Host "`nView.php fixes completed!" -ForegroundColor Green
Write-Host "Please restart your Laravel development server." -ForegroundColor Yellow
