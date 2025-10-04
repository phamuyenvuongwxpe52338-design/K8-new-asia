# PowerShell script to fix Laravel return type compatibility issues for PHP 8.2

$fixes = @(
    # Http\Request.php - ArrayAccess methods
    @{
        file = "vendor\laravel\framework\src\Illuminate\Http\Request.php"
        patterns = @(
            @{ search = "public function offsetExists(`$offset)"; replace = "public function offsetExists(`$offset): bool" }
            @{ search = "public function offsetGet(`$offset)"; replace = "public function offsetGet(`$offset): mixed" }
            @{ search = "public function offsetSet(`$offset, `$value)"; replace = "public function offsetSet(`$offset, `$value): void" }
            @{ search = "public function offsetUnset(`$offset)"; replace = "public function offsetUnset(`$offset): void" }
        )
    }
    # Database\Eloquent\Model.php - ArrayAccess and JsonSerializable methods
    @{
        file = "vendor\laravel\framework\src\Illuminate\Database\Eloquent\Model.php"
        patterns = @(
            @{ search = "public function offsetExists(`$offset)"; replace = "public function offsetExists(`$offset): bool" }
            @{ search = "public function offsetGet(`$offset)"; replace = "public function offsetGet(`$offset): mixed" }
            @{ search = "public function offsetSet(`$offset, `$value)"; replace = "public function offsetSet(`$offset, `$value): void" }
            @{ search = "public function offsetUnset(`$offset)"; replace = "public function offsetUnset(`$offset): void" }
            @{ search = "public function jsonSerialize()"; replace = "public function jsonSerialize(): mixed" }
        )
    }
    # Pagination\AbstractPaginator.php - ArrayAccess, Countable, IteratorAggregate methods
    @{
        file = "vendor\laravel\framework\src\Illuminate\Pagination\AbstractPaginator.php"
        patterns = @(
            @{ search = "public function offsetExists(`$key)"; replace = "public function offsetExists(`$key): bool" }
            @{ search = "public function offsetGet(`$key)"; replace = "public function offsetGet(`$key): mixed" }
            @{ search = "public function offsetSet(`$key, `$value)"; replace = "public function offsetSet(`$key, `$value): void" }
            @{ search = "public function offsetUnset(`$key)"; replace = "public function offsetUnset(`$key): void" }
            @{ search = "public function count()"; replace = "public function count(): int" }
            @{ search = "public function getIterator()"; replace = "public function getIterator(): \Traversable" }
        )
    }
    # Support\Collection.php - ArrayAccess, Countable, IteratorAggregate, JsonSerializable methods
    @{
        file = "vendor\laravel\framework\src\Illuminate\Support\Collection.php"
        patterns = @(
            @{ search = "public function offsetExists(`$key)"; replace = "public function offsetExists(`$key): bool" }
            @{ search = "public function offsetGet(`$key)"; replace = "public function offsetGet(`$key): mixed" }
            @{ search = "public function offsetSet(`$key, `$value)"; replace = "public function offsetSet(`$key, `$value): void" }
            @{ search = "public function offsetUnset(`$key)"; replace = "public function offsetUnset(`$key): void" }
            @{ search = "public function count()"; replace = "public function count(): int" }
            @{ search = "public function getIterator()"; replace = "public function getIterator(): \ArrayIterator" }
            @{ search = "public function jsonSerialize()"; replace = "public function jsonSerialize(): mixed" }
        )
    }
    # Database\Eloquent\Collection.php
    @{
        file = "vendor\laravel\framework\src\Illuminate\Database\Eloquent\Collection.php"
        patterns = @(
            @{ search = "public function offsetExists(`$key)"; replace = "public function offsetExists(`$key): bool" }
            @{ search = "public function offsetGet(`$key)"; replace = "public function offsetGet(`$key): mixed" }
            @{ search = "public function offsetSet(`$key, `$value)"; replace = "public function offsetSet(`$key, `$value): void" }
            @{ search = "public function offsetUnset(`$key)"; replace = "public function offsetUnset(`$key): void" }
        )
    }
    # View\View.php - ArrayAccess methods
    @{
        file = "vendor\laravel\framework\src\Illuminate\View\View.php"
        patterns = @(
            @{ search = "public function offsetExists(`$key)"; replace = "public function offsetExists(`$key): bool" }
            @{ search = "public function offsetGet(`$key)"; replace = "public function offsetGet(`$key): mixed" }
            @{ search = "public function offsetSet(`$key, `$value)"; replace = "public function offsetSet(`$key, `$value): void" }
            @{ search = "public function offsetUnset(`$key)"; replace = "public function offsetUnset(`$key): void" }
        )
    }
)

Write-Host "Starting Laravel return type fixes for PHP 8.2 compatibility..." -ForegroundColor Green

foreach ($fix in $fixes) {
    $filePath = Join-Path $PSScriptRoot $fix.file
    
    if (Test-Path $filePath) {
        Write-Host "Processing: $($fix.file)" -ForegroundColor Yellow
        
        $content = Get-Content $filePath -Raw
        $modified = $false
        
        foreach ($pattern in $fix.patterns) {
            if ($content -match [regex]::Escape($pattern.search)) {
                $content = $content -replace [regex]::Escape($pattern.search), $pattern.replace
                $modified = $true
                Write-Host "  - Fixed: $($pattern.search)" -ForegroundColor Cyan
            }
        }
        
        if ($modified) {
            Set-Content $filePath $content -NoNewline
            Write-Host "  ✓ File updated successfully" -ForegroundColor Green
        } else {
            Write-Host "  - No changes needed" -ForegroundColor Gray
        }
    } else {
        Write-Host "File not found: $($fix.file)" -ForegroundColor Red
    }
}

Write-Host "`nAll fixes completed!" -ForegroundColor Green
Write-Host "Please restart your Laravel development server." -ForegroundColor Yellow
