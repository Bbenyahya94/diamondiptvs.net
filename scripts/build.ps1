$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root 'dist'
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
New-Item -ItemType Directory -Force -Path $dist | Out-Null
Copy-Item (Join-Path $root 'src\*') $dist -Recurse -Force
$languages = @('en','de','nl','fr','es','ar')
$pages = @('plans','resellers','panel','devices','guides','faq','blog','about','contact','privacy','refund','dmca')
foreach ($lang in $languages) {
  $dir = Join-Path $dist $lang; New-Item -ItemType Directory -Force -Path $dir | Out-Null
  Copy-Item (Join-Path $dist 'template.html') (Join-Path $dir 'index.html') -Force
  foreach ($page in $pages) { $p=Join-Path $dir $page; New-Item -ItemType Directory -Force -Path $p | Out-Null; Copy-Item (Join-Path $dist 'template.html') (Join-Path $p 'index.html') -Force }
  foreach ($article in @('getting-started','reseller-credits','netherlands-setup')) { $p=Join-Path $dir "blog\$article"; New-Item -ItemType Directory -Force -Path $p | Out-Null; Copy-Item (Join-Path $dist 'template.html') (Join-Path $p 'index.html') -Force }
}
$urls = @()
foreach ($lang in $languages) { $urls += "https://diamondiptvs.tv/$lang/"; foreach ($page in $pages) { $urls += "https://diamondiptvs.tv/$lang/$page/" }; foreach ($article in @('getting-started','reseller-credits','netherlands-setup')) { $urls += "https://diamondiptvs.tv/$lang/blog/$article/" } }
$items = ($urls | ForEach-Object { "<url><loc>$_</loc></url>" }) -join ''
Set-Content -LiteralPath (Join-Path $dist 'sitemap.xml') -Value "<?xml version=`"1.0`" encoding=`"UTF-8`"?><urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`">$items</urlset>" -Encoding utf8
Remove-Item (Join-Path $dist 'template.html')
Copy-Item (Join-Path $root 'site.config.js') (Join-Path $dist 'site.config.js') -Force
