$index = "index.html"

$content = Get-Content $index -Raw

# Ajout du CSS
if ($content -notmatch 'iad-theme/iad\.css') {
    $css = '<link rel="stylesheet" href="iad-theme/iad.css">'
    $content = $content.Replace(
        '<link rel="stylesheet" href="style.css">',
        "<link rel=""stylesheet"" href=""style.css"">`r`n$css"
    )
}

# Ajout du JS
if ($content -notmatch 'iad-theme/iad\.js') {
    $js = '<script src="iad-theme/iad.js"></script>'
    $content = $content.Replace(
        '</body>',
        "$js`r`n</body>"
    )
}

Set-Content -Path $index -Value $content -Encoding UTF8

Write-Host "✅ index.html modifié."