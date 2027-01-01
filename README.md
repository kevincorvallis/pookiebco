# pookiebco

The landing page for Colette, a language tutor you learn with by talking. It's one HTML file, in English and Korean.

Live at [pookiebco.com](https://pookiebco.com).

Open `index.html` to see it on your own computer. `deploy.sh` publishes it to Cloudflare Pages.

## Manual deployment

Run `npx wrangler login` from an empty directory, with Cloudflare API
credential variables unset. No token is needed in this project.

`./deploy.sh` copies only `index.html` into a fresh temporary public folder,
lists the files and asks before deploying to the `pookiebco` production branch.
It runs Wrangler from a separate temporary directory, clears API credential variables and removes
the temporary folder on exit. Review the HTML and file list before confirming.

Never deploy the repository root. Keep `.env` and other secrets out of Git and
the upload. Ignore rules are a safeguard, not proof that a file is safe.
New pages or assets must be explicitly added to the staging step and reviewed.
This script is manual-only. For automation, use a separate deployment flow with
a narrowly scoped credential stored in the deployment system, not in public files.
