# Upload Instructions

## Option A: Upload With GitHub Web

1. Create a new GitHub repository, for example `gmt-plot-skill`.
2. Open the repository page and choose **Add file > Upload files**.
3. Upload all files from this folder:

   `gmt-plot-skill-public/`

4. Commit to the `main` branch.

## Option B: Upload With Git

Install Git first, then run:

```powershell
cd "D:\code x\gmt-plot-skill-public"
git init
git add .
git commit -m "Add gmt-plot Codex skill"
git branch -M main
git remote add origin https://github.com/<your-username>/gmt-plot-skill.git
git push -u origin main
```

## Option C: Let Codex Push It Later

After Git or GitHub CLI is installed and authenticated, ask Codex to push this folder to your repository.

Required information:

- GitHub username
- Repository name
- Whether the repository is public or private
