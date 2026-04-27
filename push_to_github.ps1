# PowerShell script to push to GitHub
# Run this in PowerShell

cd "c:\Users\nada ibrahem\OneDrive - MUST University\Desktop\task10\task10"

# Add remote repository
git remote add origin https://github.com/Nada690/Task10.git

# Push master branch
git push -u origin master

# Push feature branch
git push -u origin feature/identity-rbac

Write-Host "Done! Repository pushed to: https://github.com/Nada690/Task10"
