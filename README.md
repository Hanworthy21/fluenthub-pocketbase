# PocketBase on Render

Single-file Docker deployment of PocketBase for Render.com.

## Deploy

1. Push this folder as its own GitHub repo.
2. On <https://render.com> → **New + → Web Service** → connect repo.
3. Runtime: **Docker** (auto-detected).
4. Plan: **Free**.
5. Click **Create Web Service**.

Render gives you a URL like `https://fluenthub-pocketbase.onrender.com`.
Open `/_/` on that URL to set the admin account and create collections.

## ⚠️ Free tier limitations

- Container sleeps after 15 min of no traffic (wakes on first request, ~30s cold start).
- **Filesystem is not persistent** across deploys on the free tier. Data inside
  `pb_data/` will be wiped on every redeploy. OK for testing, not production.
- For persistent data: upgrade to Starter ($7/mo with persistent disk) or use
  S3 backups (PocketBase supports S3 out of the box from admin UI → Settings → Backups).
