# Copy profile.jpg from project root to public/ so Vite dev server serves it at /profile.jpg
$src = "C:\Users\razzp\OneDrive\Desktop\Portfolio1\profile.jpg"
$dst = "C:\Users\razzp\OneDrive\Desktop\Portfolio1\public\profile.jpg"

if (-not (Test-Path $src)) {
    Write-Error "Source file not found: $src. Save the image to the path first or run save-profile-from-clipboard.ps1"
    exit 1
}

try {
    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "Copied $src to $dst"
} catch {
    Write-Error "Failed to copy: $_"
    exit 1
}
