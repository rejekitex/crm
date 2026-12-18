# CRM Bordir

Lead CRM for embroidery businesses (bordir atribut / papan nama TNI), built for a 5-person WhatsApp cold-calling team offering sage green ripstop fabric for TNI name boards.

## Stack
- Supabase (Postgres, Auth, RLS) — project `crm-bordir`, region ap-southeast-1 (Singapore)
- Web viewer (to be built): map + table, prospect status marking, lead assignment, call logs

## Database
Schema lives in `supabase/migrations/`. Tables:
- `businesses` — embroidery business leads with contact, location, rating, priority score, prospect status, assignee
- `call_logs` — WhatsApp/call history, result, notes, next follow-up
- `profiles` — team members (admin / caller)

Prospect statuses: `belum_dihubungi`, `sudah_dihubungi`, `follow_up`, `prospek`, `closing`, `tidak_tertarik`, `nomor_tidak_aktif`.

## Data rules
- Never commit lead data or phone numbers to this repo. Leads live in Supabase only.
- Search keywords are in `docs/keywords.csv`.

## Web viewer
Static app: `index.html` + `config.js` (Supabase publishable key, RLS-protected).
Features: team login, stats, search/filter (segment, status, city, WhatsApp, my leads),
map pins colored by prospect status, detail drawer with WhatsApp/Maps/social links,
status marking, lead assignment, notes, follow-up date, and call-log history.

Deploy anywhere static (GitHub Pages, Vercel, Netlify). Team accounts are created
in Supabase Dashboard > Authentication > Users; a profile row is auto-created on signup.
