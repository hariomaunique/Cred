<div align="center">

# Cred — My Credential Manager

**Simple, Fast, Encrypted Multi-User Desktop Credential Manager for Windows**

[![Platform](https://img.shields.io/badge/Platform-Windows%20(x64)-0078D6?style=for-the-badge&logo=windows)](https://github.com/hariomaunique/cred/releases/latest)
[![Version](https://img.shields.io/badge/Version-v1.0.0-2563EB?style=for-the-badge)](https://github.com/hariomaunique/cred/releases/latest)
[![Encryption](https://img.shields.io/badge/Encryption-AES--256--GCM-16A34A?style=for-the-badge)](#security--privacy)
[![Offline First](https://img.shields.io/badge/Storage-100%25%20Local-0F172A?style=for-the-badge)](#security--privacy)

<br />

[**Download Latest `Cred.exe`**](https://github.com/hariomaunique/cred/releases/latest) · [View Changelog](./CHANGELOG.md) · [Report an Issue](https://github.com/hariomaunique/cred/issues)

</div>

---

## Why Cred?

Most password managers feel bloated or force your data onto third-party cloud servers. **Cred** is a lightweight, zero-lag Windows desktop app built for developers, freelancers, and everyday users who want:

- **Platform-Grouped Dashboard** — Instantly see how many accounts you have per platform (Google, GitHub, Instagram, Vercel, Render, HackerOne, etc.) in a clean 5-column grid.
- **Password Type System (`L1`, `L2`, `P1`, `PL1`...)** — Group shared password levels into reusable Password Types. Update a Password Type once and every linked account updates automatically.
- **Breach Detection (k-Anonymity)** — Check if any Password Type or custom password has appeared in a known data breach using HaveIBeenPwned's k-Anonymity model (only the first 5 SHA-1 characters are checked; your password never leaves your PC).
- **Multi-User & Client Profiles** — Create isolated encrypted vaults for yourself (`Owner`) and separate profiles for your `Clients` or `Personal` use, all from one app.
- **Custom Platforms & Auto Favicons** — 24+ priority-ordered platforms built in, plus the ability to add/reorder platforms in Settings with automatic favicon fetching and local caching.

---

## Screenshots

| Login & Profile Switcher | Dashboard Overview |
| :---: | :---: |
| ![Login Screen](./screenshots/login.jpg) | ![Dashboard](./screenshots/dashboard.jpg) |
| *Master password lock & multi-profile switcher* | *5-column platform summary with breach status* |

| Multi-User & Client Profiles | Settings & Platform Priority |
| :---: | :---: |
| ![Profile and Users](./screenshots/profile-users.jpg) | ![Settings](./screenshots/settings.jpg) |
| *Manage Owner & isolated Client vaults* | *Auto-lock, breach alerts & priority-ordered platforms* |

---

## Download & Quick Start

1. Go to [**Releases**](https://github.com/hariomaunique/cred/releases/latest) and download **`Cred.exe`** (portable Windows 64-bit executable — no installation required).
2. Double-click `Cred.exe` to launch.
3. On first launch, create your **Owner Profile** and set a strong **Master Password**.
4. Add your **Password Types** (e.g., `L1`, `L2`, `P1`) and start organizing your accounts in the **Vault**.

> **Tip:** You can verify the integrity of your downloaded `Cred.exe` using the `SHA256` checksum published with each GitHub Release.

---

## Security & Privacy

- **AES-256-GCM Encryption:** Every user profile's vault is encrypted locally on disk using `AES-256-GCM` with authenticated tamper detection.
- **PBKDF2-SHA512 Key Derivation:** Keys and master password verifiers are derived using `100,000` PBKDF2-SHA512 iterations with unique random salts per profile.
- **Zero Cloud Lock-In:** All encrypted `.vault.enc` files stay on your own Windows PC (path visible inside **Settings**).
- **Auto-Lock Protection:** Configurable inactivity timer locks the vault automatically.

---

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for full version history and release notes.

---

<div align="center">
  <sub>Built with care by Hariom · Cred: My Credential Manager</sub>
</div>
