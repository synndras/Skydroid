param(
    [Parameter(Mandatory=$true)]
    [string]$DecodedApkRoot
)
$ErrorActionPreference = 'Stop'
$targetRoot = (Resolve-Path -LiteralPath $DecodedApkRoot).Path
if (-not (Test-Path -LiteralPath (Join-Path $targetRoot 'AndroidManifest.xml'))) {
    throw 'Target must be an Apktool-decoded TESV LE APK.'
}
$sourceRoot = Join-Path $PSScriptRoot 'smali_classes2\com\tj\skyrim'
$targetSmali = Join-Path $targetRoot 'smali_classes2\com\tj\skyrim'
if (-not (Test-Path -LiteralPath $targetSmali)) {
    throw 'Target does not contain the expected smali_classes2 package.'
}
$metadataPath = Join-Path $targetRoot 'apktool.yml'
if (-not (Test-Path -LiteralPath $metadataPath)) {
    throw 'Target is missing apktool.yml.'
}
$metadata = Get-Content -LiteralPath $metadataPath -Raw
$metadata = [regex]::Replace($metadata, '(?m)^(\s*versionCode:\s*)\d+', '${1}110')
$metadata = [regex]::Replace($metadata, '(?m)^(\s*versionName:\s*).+$', '${1}0.23.1-pre11')
$manifestPath = Join-Path $targetRoot 'AndroidManifest.xml'
$manifest = Get-Content -LiteralPath $manifestPath -Raw
if ($manifest -notmatch 'android\.permission\.INTERNET') {
    $manifest = [regex]::Replace($manifest, '(?=<application\b)', ('    <uses-permission android:name="android.permission.INTERNET"/>' + [Environment]::NewLine + '    '), 1)
    Set-Content -LiteralPath $manifestPath -Value $manifest -NoNewline -Encoding utf8
}
Get-ChildItem -LiteralPath (Join-Path $targetRoot 'res') -Directory -Filter 'values*' | ForEach-Object {
    $stringsPath = Join-Path $_.FullName 'strings.xml'
    if (Test-Path -LiteralPath $stringsPath) {
        $strings = Get-Content -LiteralPath $stringsPath -Raw
        $updated = [regex]::Replace($strings, '(?s)(<string\s+name="app_name"[^>]*>).*?(</string>)', '${1}Skydroid${2}')
        if ($updated -ne $strings) { Set-Content -LiteralPath $stringsPath -Value $updated -NoNewline -Encoding utf8 }
    }
}
Set-Content -LiteralPath $metadataPath -Value $metadata -NoNewline -Encoding utf8
Get-ChildItem -LiteralPath $sourceRoot -File -Filter '*.smali' | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $targetSmali $_.Name) -Force
}
$sourceHud = Join-Path $PSScriptRoot 'assets\hud'
if (Test-Path -LiteralPath $sourceHud) {
    $targetHud = Join-Path $targetRoot 'assets\hud'
    New-Item -ItemType Directory -Path $targetHud -Force | Out-Null
    Get-ChildItem -LiteralPath $sourceHud -File | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $targetHud $_.Name) -Force
    }
}
