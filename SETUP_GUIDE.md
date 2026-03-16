# GymOS — Complete Setup Guide

## Your project files
```
gym-website/
├── index.html        ← Dashboard
├── members.html      ← Member Management
├── trainers.html     ← Trainer Management
├── payments.html     ← Fee / Payment Tracking
├── equipment.html    ← Equipment & Maintenance
├── attendance.html   ← Attendance Tracker
├── styles.css        ← All styling
├── js/
│   └── supabase.js   ← Database connection (edit this!)
└── schema.sql        ← Run this in Supabase
```

---

## STEP 1 — Set up Supabase (free database)

1. Go to https://supabase.com and sign up for free
2. Click "New Project"
   - Name: `gym-management`
   - Set a strong database password (save it!)
   - Choose a region close to you (e.g. South Asia)
3. Wait ~2 minutes for the project to be ready
4. Click "SQL Editor" in the left sidebar
5. Click "New Query"
6. Open `schema.sql` from this folder, copy ALL content, paste into the editor
7. Click "Run" — you should see "Success. No rows returned"
8. Go to Settings → API (left sidebar)
9. Copy these two values:
   - **Project URL** (looks like: https://abcxyz123.supabase.co)
   - **anon public** key (long string starting with "eyJ...")

---

## STEP 2 — Connect your website to Supabase

Open `js/supabase.js` and replace the two placeholder values:

```js
const SUPABASE_URL = 'https://YOUR_PROJECT_ID.supabase.co';  // ← paste Project URL
const SUPABASE_KEY = 'YOUR_ANON_PUBLIC_KEY';                  // ← paste anon key
```

Save the file.

---

## STEP 3 — Test locally (optional but recommended)

You need a local server because of ES module imports.
If you have Python installed:

```bash
cd gym-website
python -m http.server 8080
```

Then open: http://localhost:8080

Or install the VS Code "Live Server" extension and click "Go Live".

---

## STEP 4 — Create a GitHub repository

1. Go to https://github.com and sign in (create account if needed)
2. Click the "+" icon → "New repository"
3. Repository name: `gym-website`
4. Keep it Public
5. Do NOT check "Add README" (you already have files)
6. Click "Create repository"

---

## STEP 5 — Push your code to GitHub

Open your terminal/command prompt in the `gym-website` folder:

```bash
# Initialize git
git init

# Add all files
git add .

# First commit
git commit -m "Initial gym management system"

# Set branch name
git branch -M main

# Connect to your GitHub repo (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/gym-website.git

# Push to GitHub
git push -u origin main
```

---

## STEP 6 — Enable GitHub Pages (free hosting)

1. Go to your repository on GitHub
2. Click "Settings" (top tab)
3. Scroll down to "Pages" in the left sidebar
4. Under "Source" → select branch: `main`, folder: `/ (root)`
5. Click "Save"
6. Wait 1-2 minutes
7. Your site will be live at:
   **https://YOUR_USERNAME.github.io/gym-website**

---

## STEP 7 — Every time you make changes

```bash
git add .
git commit -m "describe what you changed"
git push
```

GitHub Pages will automatically update within 1-2 minutes.

---

## Troubleshooting

| Problem | Solution |
|---|---|
| Blank page / errors in console | Check SUPABASE_URL and SUPABASE_KEY in js/supabase.js |
| "Failed to load" errors | Make sure you ran schema.sql in Supabase SQL Editor |
| Site not loading on GitHub Pages | Wait 2-3 minutes after enabling, do a hard refresh (Ctrl+Shift+R) |
| Can't push to GitHub | Run: `git config --global user.email "you@email.com"` then retry |
| CORS errors | In Supabase → Settings → API → Add your GitHub Pages URL to allowed origins |

---

## Tech Stack Summary

| Layer | Technology | Cost |
|---|---|---|
| Frontend | HTML + CSS + JavaScript | Free |
| Hosting | GitHub Pages | Free |
| Database | Supabase (PostgreSQL) | Free (up to 500MB) |
| DB Client | @supabase/supabase-js | Free |
