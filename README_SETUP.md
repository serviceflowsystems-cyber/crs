# System-Based CRS — GitHub + Supabase Setup

This package is already configured with your Supabase project URL and publishable key.

## What you still need to do

1. In Supabase, run `supabase_schema.sql` in SQL Editor.
2. Upload this whole folder to a GitHub repo named `systembased-crs`.
3. Turn on GitHub Pages: Settings → Pages → Deploy from branch → main → /root.
4. Open the GitHub Pages link, create a login, add a test lead, and click Push cloud.
5. Open the same link on your phone, sign in, and click Pull cloud.

## Files

- `index.html` — the CRS app with Supabase already configured.
- `supabase_schema.sql` — copy/paste this into Supabase SQL Editor and run it.
- `assets/` — offer PDF and workbook.
- `docs/` — operating manual.

## Supabase Auth

If sign-up says you need email confirmation, go to Supabase → Authentication → Providers/Settings and either confirm the email or turn off email confirmation while testing.
