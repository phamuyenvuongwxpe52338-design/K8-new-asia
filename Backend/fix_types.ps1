# Fix Laravel return type compatibility for PHP 8.2

Write-Host "Fixing Laravel return types..." -ForegroundColor Green

# Fix Http\Request.php
$file1 = "vendor\laravel\framework\src\Illuminate\Http\Request.php"
if (Test-Path $file1) {
    $content = Get-Content $file1 -Raw
    $content = $content -replace "public function offsetExists\(\`$offset\)", "public function offsetExists(`$offset): bool"
    $content = $content -replace "public function offsetGet\(\`$offset\)", "public function offsetGet(`$offset): mixed"
    $content = $content -replace "public function offsetSet\(\`$offset, \`$value\)", "public function offsetSet(`$offset, `$value): void"
    $content = $content -replace "public function offsetUnset\(\`$offset\)", "public function offsetUnset(`$offset): void"
    Set-Content $file1 $content -NoNewline
    Write-Host "Fixed: $file1" -ForegroundColor Yellow
}

# Fix Database\Eloquent\Model.php
$file2 = "vendor\laravel\framework\src\Illuminate\Database\Eloquent\Model.php"
if (Test-Path $file2) {
    $content = Get-Content $file2 -Raw
    $content = $content -replace "public function offsetExists\(\`$offset\)", "public function offsetExists(`$offset): bool"
    $content = $content -replace "public function offsetGet\(\`$offset\)", "public function offsetGet(`$offset): mixed"
    $content = $content -replace "public function offsetSet\(\`$offset, \`$value\)", "public function offsetSet(`$offset, `$value): void"
    $content = $content -replace "public function offsetUnset\(\`$offset\)", "public function offsetUnset(`$offset): void"
    $content = $content -replace "public function jsonSerialize\(\)", "public function jsonSerialize(): mixed"
    Set-Content $file2 $content -NoNewline
    Write-Host "Fixed: $file2" -ForegroundColor Yellow
}

# Fix Pagination\AbstractPaginator.php
$file3 = "vendor\laravel\framework\src\Illuminate\Pagination\AbstractPaginator.php"
if (Test-Path $file3) {
    $content = Get-Content $file3 -Raw
    $content = $content -replace "public function offsetExists\(\`$key\)", "public function offsetExists(`$key): bool"
    $content = $content -replace "public function offsetGet\(\`$key\)", "public function offsetGet(`$key): mixed"
    $content = $content -replace "public function offsetSet\(\`$key, \`$value\)", "public function offsetSet(`$key, `$value): void"
    $content = $content -replace "public function offsetUnset\(\`$key\)", "public function offsetUnset(`$key): void"
    $content = $content -replace "public function count\(\)", "public function count(): int"
    $content = $content -replace "public function getIterator\(\)", "public function getIterator(): \Traversable"
    Set-Content $file3 $content -NoNewline
    Write-Host "Fixed: $file3" -ForegroundColor Yellow
}

# Fix Support\Collection.php
$file4 = "vendor\laravel\framework\src\Illuminate\Support\Collection.php"
if (Test-Path $file4) {
    $content = Get-Content $file4 -Raw
    $content = $content -replace "public function offsetExists\(\`$key\)", "public function offsetExists(`$key): bool"
    $content = $content -replace "public function offsetGet\(\`$key\)", "public function offsetGet(`$key): mixed"
    $content = $content -replace "public function offsetSet\(\`$key, \`$value\)", "public function offsetSet(`$key, `$value): void"
    $content = $content -replace "public function offsetUnset\(\`$key\)", "public function offsetUnset(`$key): void"
    $content = $content -replace "public function count\(\)", "public function count(): int"
    $content = $content -replace "public function getIterator\(\)", "public function getIterator(): \ArrayIterator"
    $content = $content -replace "public function jsonSerialize\(\)", "public function jsonSerialize(): mixed"
    Set-Content $file4 $content -NoNewline
    Write-Host "Fixed: $file4" -ForegroundColor Yellow
}

Write-Host "All fixes completed!" -ForegroundColor Green
