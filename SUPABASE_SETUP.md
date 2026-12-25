# LocalPro + Supabase setup

This repository is a static GitHub Pages site. Supabase will provide the database and authentication; GitHub Pages will continue to host the website.

## Current status

- The existing contact form still opens WhatsApp and stores a local demo copy in the visitor's browser.
- No Supabase project is connected yet.
- Do not paste a Supabase service-role key into this repository or into browser JavaScript.
- The Supabase publishable/anon key is designed for browser use only when Row Level Security (RLS) is enabled and policies are restrictive.

## Setup

1. Create a Supabase project at https://supabase.com/dashboard.
2. Open **SQL Editor**, create a new query, paste the contents of `supabase/schema.sql`, and run it.
3. In **Authentication → Users**, create the administrator account.
4. Copy that user's UUID and run the final commented SQL statement in `schema.sql`, replacing the placeholder with the UUID.
5. In **Project Settings → API**, copy the Project URL and the publishable key (or legacy anon key). Never use the service-role/secret key in the website.
6. Keep these values private until the site integration is ready. They are configuration values, not passwords, but should still be shared only through an appropriate secure workflow.

## Security model

- Anonymous visitors can only INSERT a valid request with consent.
- Anonymous visitors cannot read, update, or delete customer requests.
- Authenticated users can manage requests only if their Auth user UUID is explicitly present in `public.admin_users`.
- The admin table only lets a signed-in user read their own admin record.
- RLS is not a spam-prevention system. Before public launch, add CAPTCHA or an Edge Function with rate limiting and server-side validation.

## Launch checklist

- Connect the project URL and publishable key to the front-end integration.
- Replace local-only admin behaviour with Supabase Auth and database-backed admin views.
- Test visitor submission, admin sign-in, request listing, status changes, and access denial for non-admin users.
- Remove or clearly label demo-only local storage behaviour.
- Add a privacy notice and a retention/deletion process before collecting real customer data.
