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
