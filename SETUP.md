# ANSTRO — Setup & Launch Guide

This turns ANSTRO from a static demo into a real site with a database,
an admin login, live publishing, and comments. It takes about 10–15
minutes and everything is free at this scale.

## What you're getting
- `index.html` — the public homepage (feed + search + WalkTalk globe)
- `article.html` — the page a single article opens on, with comments
- `admin.html` — where you log in and publish/edit/delete entries
- `config.js` — the one file you'll edit
- `schema.sql` — the database structure
- This guide

---

## Step 1 — Create your Supabase project
1. Go to **https://supabase.com** and sign up (free, no card needed).
2. Click **New Project**.
3. Pick any name (e.g. "anstro"), set a database password (save it
   somewhere safe), pick the region closest to your readers, click
   **Create new project**. Wait ~2 minutes for it to spin up.

## Step 2 — Create the database tables
1. In your new project, open the **SQL Editor** in the left sidebar.
2. Click **New query**.
3. Open `schema.sql` from this folder, copy *all* of it, paste it in.
4. Click **Run**. You should see "Success. No rows returned."

This creates your `articles`, `comments`, and `profiles` tables, and
sets up the security rules — visitors can read published articles and
post comments, but only admins can create, edit, or delete articles.

## Step 3 — Connect the site to your project
1. In Supabase, go to **Settings → API**.
2. Copy the **Project URL**.
3. Copy the **anon / public** key (NOT the `service_role` key — that
   one is secret and should never go in this file).
4. Open `config.js` in this folder and paste both values in:

```js
window.ANSTRO_CONFIG = {
  SUPABASE_URL: "https://xxxxxxxx.supabase.co",
  SUPABASE_ANON_KEY: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9....."
};
```

That's the only file you need to edit. Save it.

## Step 4 — Create your admin account
1. Open `admin.html` locally or after deploying (see Step 5).
2. Click **"Don't have an account? Create one"**, enter your email
   and a password, click **Create Account**.
3. Go back to Supabase → **Table Editor → profiles**.
4. Find the row with your email, click the `is_admin` cell, set it to
   `true`, save.
5. Go back to `admin.html`, sign in with your email/password — you
   now have full publishing access.

## Step 5 — Deploy it live
Easiest option — **Netlify Drop**:
1. Go to **https://app.netlify.com/drop**
2. Drag the *whole folder* (all files: index.html, article.html,
   admin.html, config.js) onto the page.
3. You'll get a live URL immediately. Everything — the globe, the
   feed, comments, admin login — works from that URL.

For a permanent setup, connect that Netlify site to a GitHub repo
instead of drag-and-drop, and point your own domain (e.g.
anstro.com) at it in Netlify's Domain settings.

## Step 6 — Publish your first real entry
1. Go to `yoursite.com/admin.html`, sign in.
2. Fill in headline, dek, body, tag, read time.
3. Check **"Publish immediately"**, click **Save Entry**.
4. Go to `yoursite.com` — it's live on the homepage and searchable.

---

## What this gives you
- **Real publishing** — write and edit from `admin.html`, no code editing needed.
- **Real comments** — stored in your database, visible to all readers.
- **Real search** — searches your actual published articles.
- **Security** — only accounts you mark `is_admin = true` can publish or edit. Everyone else can only read and comment.

## What this does NOT include (and why)
- **AI-written summaries/articles** — this needs your own Anthropic
  API key, called from a small serverless function (never expose an
  API key directly in browser code). Ask me and I'll build that
  function once you have a key from https://console.anthropic.com —
  it plugs into this same setup without changing anything above.
- **Comment moderation** — right now anyone can post a comment
  instantly. If you want approval-before-publish, or spam filtering,
  that's a small schema + admin.html change — ask and I'll add it
  before you get real public traffic.
- **Email notifications, newsletters** — the "Subscribe" box on the
  homepage is currently just a UI placeholder; wiring it to actually
  send email needs a mailing service (e.g. free tier of Resend or
  Mailchimp) with its own account, same as Supabase.

## Costs at launch scale
Supabase's free tier covers this comfortably for a new site (500MB
database, 50,000 monthly users). Netlify's free tier covers hosting
and bandwidth for a while too. You'll only need to pay if ANSTRO
gets genuinely large traffic — a good problem to have.
