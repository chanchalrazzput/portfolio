Steps to set the chat-attached image as your profile picture

1) Easiest: Save directly
- Right-click the image attachment in this chat and choose "Save image as..."
- Save it to:
  C:\Users\razzp\OneDrive\Desktop\Portfolio1\profile.jpg
- Overwrite if prompted.

2) If you prefer using clipboard + script (one-step)
- Right-click the image in this chat and choose "Copy image" (or open it and Ctrl+C).
- Open PowerShell and run (from any folder):
  powershell -ExecutionPolicy Bypass -File "C:\Users\razzp\OneDrive\Desktop\Portfolio1\save-profile-from-clipboard.ps1"
- The script will write the image to:
  C:\Users\razzp\OneDrive\Desktop\Portfolio1\profile.jpg

3) Verify
- Open the site (open the `index.html` in a browser, or run your dev server and visit the dev URL) and refresh.

Notes
- The project `index.html` now references `/profile.jpg` (absolute path). If you prefer the image in a different folder (e.g., `public/` for React), move the file and let me know and I'll update references automatically.
- If you want, I can also resize/optimize the image after you confirm it's in the project. "}