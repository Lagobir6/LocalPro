# LocalPro — Local Services Website

A responsive Arabic-first (RTL) / French (LTR) website concept for local trades and service providers, built as a portfolio project.

**Live demo:** https://lagobir6.github.io/LocalPro/  
**Repository:** https://github.com/Lagobir6/LocalPro

## Features

- Responsive landing page with six service categories, service search, gallery, FAQ and contact section.
- Arabic/French language toggle.
- Direct phone and WhatsApp contact links.
- Customer request form connected to Supabase.
- Supabase-backed admin sign-in, request listing, search, status filtering and status updates.
- Row Level Security (RLS) policies restrict customer-request reads and updates to authorised admin users.
- Business display settings are stored in the browser on the current device.

## Technology

- HTML, CSS and vanilla JavaScript.
- Supabase Auth and PostgreSQL.
- GitHub Pages deployment through GitHub Actions.

## Important notes and current limitations

- This is a portfolio/demo project, not a claim that LocalPro is an established service company.
- The photographs are illustrative stock images from Unsplash. They are not proof of completed client work.
- The public request form has database validation and RLS-backed insert permissions, but CAPTCHA and additional rate limiting still need to be added before a high-traffic public launch.
- Business settings are stored in the visitor's browser and are not yet shared across devices.
- Replace sample contact details and business information with the actual business owner's authorised details before using this as a client deployment.
- Review privacy notice, data retention and consent wording for the laws and location where the site will operate.

## Run locally

Open `index.html` in a modern browser. The hosted version uses the configured Supabase project. Do not put Supabase secret/service-role keys in front-end code; only the publishable key belongs in the browser.

## Deployment

The project is published with GitHub Pages. Pushing changes to the `main` branch triggers the GitHub Actions deployment workflow.

## Before production use

1. Add CAPTCHA with server-side verification and rate limiting.
2. Complete an end-to-end admin test: sign in, view a request and change its status.
3. Replace illustrative images and sample contact details with approved client assets and information.
4. Review privacy, consent, retention and security settings.
5. Add an appropriate licence before redistribution.
