# Security notes

- The `sb_publishable_...` key in each `config.js` is public by design. Row Level Security in the database is what protects data.
- NEVER commit the Supabase `service_role` key, the database password, or any other secret.
- Roles: player, developer, moderator, admin, owner. Role changes only happen through `set_user_role`, and only the owner can change admins or owners.
- Games run in an iframe with `sandbox="allow-scripts allow-pointer-lock"` (no same-origin access).
- Each site sends security headers from its `vercel.json` (CSP, HSTS, X-Frame-Options, nosniff).
- To do in the Supabase dashboard: turn on leaked password protection, and add the three site URLs under Authentication > URL Configuration.
- Known limit: play counts can be inflated by repeated opens.
