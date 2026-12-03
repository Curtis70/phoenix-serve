# Phoenix Serve

Process-serving management for Curtis Civil Process: jobs, attempts, court cases, companies (clients), invoices, server pay, and user roles. It's one `index.html` file that talks to your Supabase project. There's no build step and no server to run.

## What's inside

| Page | What it does |
|---|---|
| **Overview** | Live stats: jobs created, jobs due, attempts, served, attempts per job, invoices issued and paid, open balance with 30/60/90/120 aging, server pay owed |
| **Jobs** | Search and filter jobs, add or edit a job, log attempts (with GPS and a description of the person served), upload papers, print an **Affidavit of Service** |
| **Court Cases** | Jobs grouped by case number, with the next court date |
| **Companies** | Your clients, with default fee, terms, open jobs and balance |
| **Invoices** | Bill served jobs, Draft → Sent → Paid, print or save as PDF |
| **Server Pay** | Unpaid and paid pay grouped by server, "mark all paid", server roster |
| **My Account** | Company settings, user roles (owner / staff / server / client), password |

Roles are enforced in the database (row-level security). A **server** sees only jobs assigned to them and can log attempts. A **client** sees only their own jobs and can submit service requests.

## One-time setup (5 minutes)

1. **Run the setup SQL.** In Supabase, open **SQL Editor**, paste `supabase/phoenix_setup.sql` and click **Run**. This lets the first account become the owner and lets the owner assign roles.
2. **Set the auth redirect.** In Supabase, go to **Authentication → URL Configuration**. Set **Site URL** to wherever you host Phoenix Serve (for example `https://YOURNAME.github.io/phoenix-serve/`).
3. **Create your account.** Open the app, click **Create an account**, confirm your email, then sign in. The first account becomes the **owner**.
4. **Add your team.** Servers and clients create their own accounts. Then, under **My Account → Users**, set each person's role and link them to their server or company record.

The Supabase URL and the public "anon" key are already in `index.html`. They're meant to be public; your data is protected by your login and the database's row-level security. **Never** put the `service_role` key in this file.

## Hosting options

### A) GitHub Pages (free; included)
1. Create a new repository on github.com called `phoenix-serve` (it can be private if your plan supports Pages on private repos).
2. Upload all the files in this folder, including the `.github` folder, and commit to `main`.
3. In the repository, go to **Settings → Pages → Source** and choose **GitHub Actions**.
4. The workflow publishes the app to `https://YOURNAME.github.io/phoenix-serve/` in about a minute. Every future commit redeploys it automatically.

### B) Netlify or Vercel (free)
Drag this folder onto https://app.netlify.com/drop, or import the GitHub repo in Vercel. There's no build command, and the output directory is `/`.

### C) Your own website
Upload `index.html` to any folder on curtiscivilprocess.com (for example `/app/`).

## Phone use (servers in the field)
Open the hosted link on a phone, then choose **Add to Home Screen**. Logging an attempt records the phone's GPS location.

## Ideas for later
- E-filing tracker (the `filings` table already exists)
- Email invoices to clients (Supabase Edge Function + Resend)
- Online card payments (Stripe Payment Links)
- Attempt photos (the `attempt-photos` storage bucket already exists)
