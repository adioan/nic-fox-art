<#
Adds photos of drawings to the site. How to use it: docs/PHOTOS.md.

1. Put photos in photos-inbox/work/ (originals) or photos-inbox/fan-art/.
   Name each photo after its drawing, for example "fox in a scarf.jpg".
2. Run:  pwsh tools/add-photos.ps1

For each photo the script:
- turns it the right way up (phones store the turn separately),
- shrinks it to 1600 px on the longest side, JPEG quality 85,
- drops all hidden photo data, such as the phone's GPS location,
- saves it as content/<work or fan-art>/<name>/image.jpg,
- makes index.md for a new drawing, ready to fill in,
- moves the original to photos-inbox/done/.
Git ignores photos-inbox/, so full-size originals never reach the public repo.
#>
param(
  [string]$Root = (Split-Path -Parent $PSScriptRoot),
  [int]$MaxSide = 1600,
  [int]$Quality = 85
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$inbox = Join-Path $Root 'photos-inbox'
$done  = Join-Path $inbox 'done'
foreach ($d in @('work', 'fan-art', 'done')) { New-Item -ItemType Directory -Force (Join-Path $inbox $d) | Out-Null }

$jpeg = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -eq 'image/jpeg'
$encParams = New-Object System.Drawing.Imaging.EncoderParameters 1
$encParams.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), ([long]$Quality)

function Get-Slug([string]$name) {
  $s = $name.ToLowerInvariant() -replace "['’]", '' -replace '[^a-z0-9]+', '-'
  return $s.Trim('-')
}

function Get-Title([string]$name) {
  # The file name, tidied: "fox_in a  scarf" becomes "Fox in a scarf". Quotes become apostrophes.
  $t = ($name -replace '[_]+', ' ' -replace '\s+', ' ' -replace '"', '').Trim()
  return $t.Substring(0, 1).ToUpperInvariant() + $t.Substring(1)
}

function New-IndexFile([string]$path, [string]$section, [string]$title) {
  $lower = $title.ToLowerInvariant()
  if ($section -eq 'fan-art') {
    $text = @"
---
# Made by tools/add-photos.ps1. Fill in the empty lines, then delete this line.
# Fan art: always name the character, where it is from, and who owns it.
title: "$title"
character: ""                     # e.g. "Grogu"
source: ""                        # e.g. "The Mandalorian"
owner: ""                         # e.g. "Lucasfilm"
year: ""
medium: "Graphite on paper"
size: ""
alt: "Pencil drawing of $lower"   # say what the drawing shows
featured: false                   # true = shown on the home page (up to 3)
weight: 10                        # order: lowest number first
---
"@
  } else {
    $text = @"
---
# Made by tools/add-photos.ps1. Fill in the empty lines, then delete this line.
title: "$title"
year: ""                          # e.g. "2025"
medium: "Graphite on paper"
size: ""                          # e.g. "A4"
alt: "Pencil drawing of $lower"   # say what the drawing shows
featured: false                   # true = shown on the home page
weight: 10                        # order: lowest number first
---
"@
  }
  Set-Content -Path $path -Value $text -Encoding utf8NoBOM
}

function Save-Photo([string]$src, [string]$dest) {
  $img = [System.Drawing.Image]::FromFile($src)
  try {
    # EXIF orientation (tag 0x0112): turn the pixels so the photo is upright.
    if ($img.PropertyIdList -contains 0x0112) {
      $o = [BitConverter]::ToUInt16($img.GetPropertyItem(0x0112).Value, 0)
      $flip = @{ 2 = 'RotateNoneFlipX'; 3 = 'Rotate180FlipNone'; 4 = 'Rotate180FlipX'; 5 = 'Rotate90FlipX'; 6 = 'Rotate90FlipNone'; 7 = 'Rotate270FlipX'; 8 = 'Rotate270FlipNone' }[[int]$o]
      if ($flip) { $img.RotateFlip([System.Drawing.RotateFlipType]::$flip) }
    }
    $scale = [Math]::Min(1.0, $MaxSide / [Math]::Max($img.Width, $img.Height))
    $w = [int][Math]::Round($img.Width * $scale)
    $h = [int][Math]::Round($img.Height * $scale)
    # A new bitmap carries no hidden photo data, so the GPS location is gone.
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    try {
      $g = [System.Drawing.Graphics]::FromImage($bmp)
      $g.InterpolationMode = 'HighQualityBicubic'
      $g.SmoothingMode = 'HighQuality'
      $g.PixelOffsetMode = 'HighQuality'
      $g.Clear([System.Drawing.Color]::White)
      $g.DrawImage($img, 0, 0, $w, $h)
      $g.Dispose()
      $bmp.Save($dest, $jpeg, $encParams)
    } finally { $bmp.Dispose() }
    return "$($w) x $($h) px"
  } finally { $img.Dispose() }
}

$found = 0
foreach ($section in @('work', 'fan-art')) {
  foreach ($file in Get-ChildItem -File (Join-Path $inbox $section)) {
    $found++
    $ext = $file.Extension.ToLowerInvariant()
    if ($ext -notin @('.jpg', '.jpeg', '.png')) {
      Write-Host "SKIPPED  $section/$($file.Name): use a JPG or PNG photo. On an iPhone, see docs/PHOTOS.md." -ForegroundColor Yellow
      continue
    }
    $slug = Get-Slug $file.BaseName
    if (-not $slug) { Write-Host "SKIPPED  $section/$($file.Name): the file name has no letters." -ForegroundColor Yellow; continue }
    $folder = Join-Path $Root "content/$section/$slug"
    $isNew = -not (Test-Path (Join-Path $folder 'index.md'))
    New-Item -ItemType Directory -Force $folder | Out-Null
    # Only one picture per drawing: remove an older one in any format.
    Get-ChildItem -File $folder -Filter 'image.*' | Remove-Item
    try {
      $size = Save-Photo $file.FullName (Join-Path $folder 'image.jpg')
    } catch {
      Write-Host "FAILED   $section/$($file.Name): $($_.Exception.Message)" -ForegroundColor Red
      continue
    }
    if ($isNew) { New-IndexFile (Join-Path $folder 'index.md') $section (Get-Title $file.BaseName) }
    $target = Join-Path $done $file.Name
    if (Test-Path $target) { $target = Join-Path $done ("{0}-{1}{2}" -f $file.BaseName, (Get-Date -Format 'yyyyMMdd-HHmmss'), $file.Extension) }
    Move-Item $file.FullName $target
    if ($isNew) {
      Write-Host "NEW      content/$section/$slug ($size). Fill in its index.md." -ForegroundColor Green
    } else {
      Write-Host "UPDATED  content/$section/$slug ($size)." -ForegroundColor Green
    }
  }
}
if ($found -eq 0) { Write-Host "No photos found. Put them in photos-inbox/work/ or photos-inbox/fan-art/ first." }
