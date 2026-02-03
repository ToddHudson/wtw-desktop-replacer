## Replace Desktop Background

This folder contains a PowerShell script and supporting files for changing your Windows desktop wallpaper to an image with the Willis Towers Watson (WTW) logo.

### Contents

- **ReplaceWallpaper.ps1**: PowerShell script to set your desktop background to one of the provided images. Run this script to update your wallpaper automatically.
- **wallpapers/**: Folder containing several high-resolution WTW-themed wallpapers. These are ready to use and include:
	- ag-carinae-hubble-wtw-4k.png
	- black-wtw-4k.png
	- geometric-abstract-wtw-4k.png
	- original-wtw-gray.png
	- stars-galaxy-wtw-4k.png
- **wtw-logo-4k.png**: High-resolution WTW logo. You can use this file to create your own branded wallpaper or overlay the logo on other images.


### Usage

1. Open PowerShell in this folder.
2. Run `./ReplaceWallpaper.ps1` to set your desktop background to the default image.
3. To set a random wallpaper from the `wallpapers/` folder, run:
	```powershell
	./ReplaceWallpaper.ps1 -Random
	```
4. Optionally, customize or add your own images to the `wallpapers/` folder for more random options.


#### Note
You can use `wtw-logo-4k.png` to make your own branded image by overlaying it on any background of your choice.
