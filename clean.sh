#!/bin/bash

# =========================================================
# GitHub Profile Cleaner 🧹
# Created by NeelPatra
#
# Description:
# Automatically finds all public forks, syncs them, handling
# locked/archived repos, and converts them to PRIVATE visibility.
# =========================================================

# 1. Safety Check: Print list of targets
echo "🔍 SCANNING: Searching for PUBLIC forks..."
echo "(Your original repositories are safe and will be ignored)"
echo "---------------------------------------------------------"

gh repo list --fork --visibility public --limit 1000

echo "---------------------------------------------------------"
echo "⚠️  WARNING: All repositories listed above will be made PRIVATE."
read -p "Do you want to proceed? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]
then
    echo "🚀 Starting Cleanup Process..."
    
    # 2. The Loop
    # We use --json nameWithOwner to get 'User/Repo' format
    gh repo list --fork --visibility public --limit 1000 --json nameWithOwner --jq '.[].nameWithOwner' | xargs -I {} sh -c '
        echo "---------------------------------"
        echo "Processing: {}"
        
        # Step A: Sync (Update Code)
        # We use "|| true" so the script continues even if sync fails (common for archived repos)
        gh repo sync {} && echo "   ✅ Synced" || echo "   ⚠️ Sync skipped (Repo might be archived/locked)"
        
        # Step B: Unlock (Unarchive)
        # Crucial Step: If a repo is archived, we must unlock it to change visibility.
        # We redirect output to /dev/null to keep it quiet.
        gh repo unarchive {} --yes > /dev/null 2>&1
        
        # Step C: Make Private
        # The --accept-visibility-change-consequences flag is mandatory for automation.
        gh repo edit {} --visibility private --accept-visibility-change-consequences
        echo "   🔒 Converted to Private"
        
        # Optional Step D: Re-archive (Optional)
        # Uncomment the line below if you want them to stay Archived. 
        # For most people, leaving them Unarchived but Private is preferred.
        # gh repo archive {} --yes > /dev/null 2>&1
    '
    
    echo "================================="
    echo "🎉 SUCCESS: Profile cleanup complete!"
    echo "Check your profile to confirm."
else
    echo "❌ Operation Cancelled."
fi
