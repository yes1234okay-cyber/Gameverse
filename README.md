# GameVerse

Three websites sharing one Supabase backend.

| Folder | Site | Who uses it |
|---|---|---|
| `public/` | GameVerse | Players |
| `studio/` | GameVerse Studio | Developers submit games |
| `control/` | GameVerse Control | Moderators, admins, owner |

Each folder is a plain static site (no build step). Deploy each folder as its own Vercel project (Framework: Other, Root Directory: the folder).

`supabase/migrations/` holds the database setup. Run the files in order (01 to 08) in the Supabase SQL Editor on a new project.

Games are submitted as an https link, reviewed in Control, and shown on the public site once approved. Games load in a sandboxed iframe.
