
$prefix = "/visionxsol-website/"

Get-ChildItem -Path "." -Recurse -Filter "*.html" -File | ForEach-Object {

    $file = $_.FullName
    $content = Get-Content -LiteralPath $file -Raw

    # Fix root-relative links and image paths
    $content = [regex]::Replace(
        $content,
        '(?i)(href|src|action)(\s*=\s*["''])/(?!visionxsol-website/|/)',
        '$1$2/visionxsol-website/'
    )

    Set-Content -LiteralPath $file -Value $content -Encoding UTF8 -NoNewline

    Write-Host "Fixed: $($_.FullName)"
}

Write-Host ""
Write-Host "All HTML pages have been updated!"
