# GitHub Profile Cleaner 🧹

> **Automate the cleanup of your GitHub profile by syncing and privatizing old forks in bulk.**

![License](https://img.shields.io/badge/License-MIT-green.svg)

## ⚠️ The Problem
Forking repositories is great for open source contribution, but over time, your profile gets cluttered with dozens of abandoned forks. This hides your actual original projects from recruiters and visitors.

## ✅ The Solution
This tool uses the GitHub CLI (`gh`) to safely tidy up your profile:
1.  **Safety Filter:** Identifies *only* forks (keeping your original creations safe).
2.  **Sync:** Updates the forks with the latest code from the original author.
3.  **Unlock & Hide:** Automatically unarchives "locked" repositories so they can be modified.
4.  **Privatize:** Moves them to private visibility to clean up your profile.

## 🛠️ Installation

### 1. Install GitHub CLI (Critical Step!)
You must install the **official** GitHub CLI tool.

**🔴 DO NOT use `npm install gh`** *(This installs an unrelated, broken package that will cause errors).*

**🟢 USE THIS INSTEAD:**
* **Windows:** `winget install --id GitHub.cli`
* **Mac:** `brew install gh`
* **Linux:** `sudo apt install gh`

### 2. Login
Authenticate with your GitHub account:

```bash
gh auth login
```

## 🚀 How to Use

- Download the clean.sh file from this repository.
- Open your terminal (Git Bash, PowerShell, or Terminal).
- Run the script:

```bash
sh clean.sh
```
- Review the list: The script will show you exactly which repos will be moved.
- Confirm: Type y to start the cleanup.

## 🧠 For Power Users (The One-Liner)

If you prefer running a single command without downloading the script:

```bash
gh repo list --fork --visibility public --limit 1000 --json nameWithOwner --jq '.[].nameWithOwner' | xargs -I {} sh -c 'gh repo sync {} || true; gh repo unarchive {} --yes; gh repo edit {} --visibility private --accept-visibility-change-consequences'
```

## 📜 License

This project is open-source and available under the MIT License.
