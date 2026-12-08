# essam-shadadi.com

Personal profile and portfolio site for Essam Shadadi, in English (`/`) and Arabic (`/ar/`, RTL).
Plain HTML, CSS and a small script: no framework, no build step, no cookies.
Hosted on **Azure Static Web Apps (Free)**, deployed by GitHub Actions.

```
src/                         site root (what gets deployed)
  index.html                 English
  ar/index.html              Arabic (RTL)
  404.html
  assets/css/site.css        shared styles, light and dark
  assets/js/site.js          scroll reveal, copy email, analytics loader
  assets/js/config.js        site settings (analytics token)
  assets/img/                portrait (webp + jpg), social preview
  staticwebapp.config.json   routes, 404, security headers (CSP, HSTS)
  robots.txt, sitemap.xml, favicon.svg
infra/terraform/             Static Web App + custom domains
.github/workflows/           checks + deploy (PR preview environments)
```

## Local preview

```bash
python3 -m http.server 8080 --directory src
# open http://localhost:8080 and http://localhost:8080/ar/
```

To test with SWA routing and headers: `npx @azure/static-web-apps-cli start src`.

## Go-live checklist

1. **Create the Static Web App** (either way):
   - Terraform:
     ```bash
     cd infra/terraform
     cp terraform.tfvars.example terraform.tfvars   # set subscription_id
     az login
     terraform init && terraform apply
     ```
   - or Portal: Static Web App, plan **Free**, deployment source **Other**.
2. **Add the deployment token to GitHub**:
   `terraform output -raw deployment_token` (or Portal > Manage deployment token), then
   repo Settings > Secrets and variables > Actions > `AZURE_STATIC_WEB_APPS_API_TOKEN`.
   Re-run the workflow on `main`. Until the secret exists, the deploy step is skipped, not failed.
3. **DNS** at your provider, using `terraform output default_host_name`:
   - `www` CNAME to `<default_host_name>`
   - apex `essam-shadadi.com`: ALIAS/ANAME (or CNAME flattening) to `<default_host_name>`.
     With Azure DNS, use an alias A record pointing to the Static Web App resource.
4. **Bind the domains**: set `enable_custom_domains = true` and `terraform apply`.
   Add the TXT record from `terraform output -raw apex_txt_validation_token` on the apex.
   Azure issues and renews TLS certificates for both names automatically.
   Optional: make one host the primary and redirect the other (Portal > Custom domains > Set default).
5. **Analytics (optional)**: create a free Cloudflare Web Analytics site for `essam-shadadi.com`
   (no need to move DNS to Cloudflare), copy the token, paste it into
   `src/assets/js/config.js`. Cookie-less; skipped for visitors with Do Not Track or GPC on.
   The CSP already allows `static.cloudflareinsights.com` and `cloudflareinsights.com`.

## Pull requests

Every PR runs HTML validation and `terraform validate`. Once the token is set, each PR also gets
its own staging URL (posted on the PR by the SWA action), removed when the PR closes.

## Editing content

All text is in the two HTML files. Change both languages together.
Portrait: replace `src/assets/img/essam-{480,960}.{webp,jpg}` with square images of the same names.
