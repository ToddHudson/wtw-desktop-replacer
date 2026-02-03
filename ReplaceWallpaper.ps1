# Get all supported Files from script root folder, put them into an ordered list
$ImageFilesLocation = "$PSScriptRoot\wallpapers"
$SortedImageFiles = Get-ChildItem -Path $ImageFilesLocation -File | Sort-Object {
    if ($_.Name -eq "original-wtw-gray.png") { 1 } else { 0 }
}, Name

$ImageFileOptions = @()
# Add a random image option
$ImageFileOptions += [PSCustomObject]@{ Number = 0; File = "Random Image"; FullName = "N/A" }

[int]$count = 1
foreach ($ImageFile in $SortedImageFiles) {
    # Create a new object that has Number and File
    $ImageFileOption = [PSCustomObject]@{ Number = $count; File = $($ImageFile.Name); FullName = $ImageFile.FullName }
    $ImageFileOptions += $ImageFileOption

    $count++
}

Write-Output("Please provide number for desired wallpaper:")
foreach ($ImageFileOption in $ImageFileOptions) {
    Write-Host "$($ImageFileOption.Number):" -ForegroundColor Blue -NoNewline
    if ($ImageFileOption.Number -eq $ImageFileOptions.Count - 1) {
        Write-Host " $($ImageFileOption.File)" -ForegroundColor DarkGray
        continue
    }
    Write-Host " $($ImageFileOption.File)" -ForegroundColor Cyan
}

$InputImageItem = Read-Host "Desired number"

# Validate input number is in list
if ($InputImageItem -match '^\d+$') {
    $SelectedImage = $ImageFileOptions | Where-Object { $_.Number -eq [int]$InputImageItem }
    if ($SelectedImage) {
        Write-Host "You selected: " -NoNewline
        if ($SelectedImage.Number -eq $ImageFileOptions.Count - 1) {
            Write-Host " $($SelectedImage.File)" -ForegroundColor DarkGray
            continue
        }
        Write-Host "$($SelectedImage.File)" -ForegroundColor Cyan
    } else {
        Write-Output("Invalid selection.")
    }
} else {
    Write-Output("Invalid input. Please enter a number.")
}

if ($InputImageItem -eq 0) {
    $RandomNumber = Get-Random -Minimum 1 -Maximum (($ImageFileOptions.Count)-2)
    $SelectedImage = $ImageFileOptions | Where-Object { $_.Number -eq $RandomNumber }
    Write-Host "Randomly selected: " -NoNewline
    Write-Host "$($SelectedImage.File)" -ForegroundColor Cyan
}

$WallpaperLocation = "$env:APPDATA\Microsoft\Windows\Themes"
$WallpaperFileName = "TranscodedWallpaper"
$WallpaperImagePath = Join-Path -Path $WallpaperLocation -ChildPath $WallpaperFileName

$ArchiveDateText = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ArchiveWallpaperFileName = "$($WallpaperFileName)_$($ArchiveDateText).old"

# Rename existing wallpaper
if (Test-Path $WallpaperImagePath) {
    Write-Host "Renaming existing file to $ArchiveWallpaperFileName"
    Rename-Item -Path $WallpaperImagePath -NewName $ArchiveWallpaperFileName -Force
}

# Copy new wallpaper
if ($SelectedImage) {
    Copy-Item -Path $SelectedImage.FullName -Destination $WallpaperImagePath -Force
}

Write-Output("Wallpaper changed successfully. Please refresh your desktop by restarting your computer.")