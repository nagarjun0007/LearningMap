# LearningMap

A simple Flask site with a data engineering roadmap and SQL practice. The site
does not need a database or external services to run.

## Run locally

### macOS: double-click

Double-click `Start LearningMap.command`. On the first run, it creates a local
Python environment and installs the required packages, so Python 3 and an
internet connection are needed. The site opens in your browser at
<http://127.0.0.1:8765/>. Keep the Terminal window open while using the site;
press Control+C to stop it. If macOS blocks the launcher, right-click it and
choose **Open**.

### Terminal

From the `LearningMap` directory:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
flask --app app run
```

Open <http://127.0.0.1:5000>. Stop the server with Ctrl+C.
Run the checks with `python -m unittest discover -s tests`.

## Deploy for free on Vercel

Vercel's Hobby plan is for personal, non-commercial use and has usage limits.
Check the current [Hobby plan terms and limits](https://vercel.com/docs/plans/hobby)
before deploying.

1. Push this project to GitHub. Do not include `.venv` or secrets.
2. Sign in to [Vercel](https://vercel.com/) with GitHub.
3. Select **Add New → Project**, import the repository, and choose the Hobby
   account. Keep the root directory at the repository root.
4. Deploy. Vercel detects the Flask `app` in `app.py` and installs
   `requirements.txt`; no build command or environment variables are needed.
5. Open the deployment URL. Vercel assigns a free `*.vercel.app` address;
   the exact name depends on availability. Future pushes to the production
   branch redeploy the site automatically.

For an optional custom domain, use **Project Settings → Domains** and follow
Vercel's DNS instructions. Custom domains usually cost money; the
`*.vercel.app` address is sufficient for free hosting.

See [Vercel's Flask guide](https://vercel.com/docs/frameworks/backend/flask)
and [domain guide](https://vercel.com/docs/domains/working-with-domains).

## Update the roadmap

Edit `templates/Data_Engineering_Plan.html` to update the live site. Replace a
resource placeholder with a link using `target="_blank"` and
`rel="noopener noreferrer"` to open it in a new tab. The original standalone
roadmap and Markdown plan outside this folder are separate copies; changes
there do not automatically update the site.

## Learning resources

The SQL practice page is linked from the SQL stage of the roadmap. Its files
live in `learning_resources/sql/`: `sales_setup.sql` creates and populates a
small SQLite database, and `questions.txt` contains exercises. Run the setup
script once in a new, empty SQLite database; it is not intended to reset an
existing database. The site displays both files and offers downloads.

To add another resource, put its files under `learning_resources/`, add a
page and route, and link it from the relevant roadmap stage. Resource files
ship with the app, so keep them public and small; do not add credentials or
personal data.
