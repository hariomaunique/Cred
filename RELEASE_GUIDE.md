# How to Publish Cred on GitHub (Binary-Only + Version Tags)

This folder (`z:\Cred\github-release`) contains **zero source code** — only your `README.md`, `CHANGELOG.md`, `screenshots/`, `LICENSE`, and `SHA256SUMS.txt`.

> **Important:** In `README.md`, replace `YOUR_USERNAME` with your actual GitHub username before pushing!

---

## 1. First-Time GitHub Setup

1. Create a new **Public** repository on GitHub named **`Cred`** (leave it empty — do not initialize with README).
2. Open PowerShell in `z:\Cred\github-release` and run:
   ```powershell
   git remote add origin https://github.com/YOUR_USERNAME/Cred.git
   git branch -M main
   git push -u origin main
   ```

---

## 2. Publish `v1.0.0` Release with `Cred.exe`

GitHub Releases lets you attach `Cred.exe` (~78 MB) cleanly to a version tag without bloating your git history.

### Option A: Using GitHub Website (Easiest)
1. Tag and push `v1.0.0`:
   ```powershell
   git tag -a v1.0.0 -m "Cred v1.0.0 - Initial Release"
   git push origin v1.0.0
   ```
2. Go to your GitHub repo → **Releases** → **Draft a new release**.
3. Choose tag **`v1.0.0`**, title **`Cred v1.0.0`**, paste the notes from `CHANGELOG.md` (and `SHA256` from `SHA256SUMS.txt`).
4. Drag & drop **`z:\Cred\release\Cred.exe`** (and `SHA256SUMS.txt`) into the binaries box.
5. Click **Publish release**!

### Option B: One-Command Script (If `gh` CLI is installed)
```powershell
.\publish-release.ps1 -Version "v1.0.0" -Notes "Initial public release of Cred: My Credential Manager"
```

---

## 3. Releasing Future Versions (`v1.1.0`, `v1.2.0`, etc.)

1. Build the new `.exe` in `z:\Cred`:
   ```powershell
   npm run pack
   ```
2. Update the version badge in `README.md` and add the new release notes in `CHANGELOG.md`.
3. Commit your changes in `z:\Cred\github-release`:
   ```powershell
   git add .
   git commit -m "Release v1.1.0"
   git push origin main
   ```
4. Create & push the new tag (`v1.1.0`) and attach the new `z:\Cred\release\Cred.exe` on GitHub Releases (or run `.\publish-release.ps1 -Version "v1.1.0"`).
