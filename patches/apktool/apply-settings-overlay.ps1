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
$metadata = [regex]::Replace($metadata, '(?m)^(\s*versionCode:\s*)\d+', '${1}101')
$metadata = [regex]::Replace($metadata, '(?m)^(\s*versionName:\s*).+$', '${1}0.23.1-pre2')
Set-Content -LiteralPath $metadataPath -Value $metadata -NoNewline -Encoding utf8
Get-ChildItem -LiteralPath $sourceRoot -File -Filter '*.smali' | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $targetSmali $_.Name) -Force
}
