# Initialize the git repository (if you haven't already)
git init

# Add all files to staging
git add .

# Commit the files
git commit -m "Initial commit: Added main script, README, and LICENSE"

# Add the remote origin (replace YOUR_USERNAME with your actual GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/feeha-psal.git

# Push to GitHub
git branch -M main
git push -u origin main
