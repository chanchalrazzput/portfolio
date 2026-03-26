# Save image from Windows clipboard to project as profile.jpg
# Usage: Copy the image to clipboard (Right click image -> Copy) then run this script in PowerShell

$target = "C:\Users\razzp\OneDrive\Desktop\Portfolio1\profile.jpg"
try {
    $img = Get-Clipboard -Format Image
} catch {
    Write-Error "Failed to read image from clipboard. Make sure an image is copied to clipboard and you're running PowerShell 5.1+."
    exit 1
}

if (-not $img) {
    Write-Error "No image found in clipboard. Copy the image first (right-click > Copy) and re-run."
    exit 1
}

# Save as JPEG
try {
    $stream = New-Object System.IO.FileStream($target, [System.IO.FileMode]::Create)
    $img.Save($stream, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $stream.Close()
    Write-Host "Saved clipboard image to $target"
} catch {
    Write-Error "Failed to save image: $_"
    exit 1
}
