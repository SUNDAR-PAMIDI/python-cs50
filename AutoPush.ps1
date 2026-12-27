$repo = "C:\Users\DELL\OneDrive\Desktop\python cs50"

Set-Location $repo

git add .

git diff --cached --quiet

if ($LASTEXITCODE -eq 1) {
    $date = Get-Date -Format "yyyy-MM-dd"
    git commit -m "Daily Python CS50 Progress - $date"
    git push origin main
}