# LockIn

A daily check-in, goal tracker and planner in a single web page.

- Top 3 for each day, daily goals with streaks, a mood and a note
- Focus timer that adds its minutes to a goal
- Month calendar at the top, with plans for each day
- A Goals page with daily and monthly goals. Make your own monthly goals, for every month or just one, and see each goal month by month
- Weekly review, which moves up under the calendar on Sundays

## Run it

Open `index.html` in a browser. There is nothing to install or build.

## Put it online

In the repository on GitHub, open **Settings > Pages**, choose **Deploy from a branch**, then pick `main` and `/ (root)`.

## Where your data is saved

With `config.js` empty, entries are saved only in the browser you use. They do not sync, and clearing your browser's site data erases them.

To sync between devices, use [Supabase](https://supabase.com):

1. Create a project.
2. In the SQL Editor, run `schema.sql` once.
3. In Authentication > URL Configuration, set the Site URL to your site's address and add the same address to the Redirect URLs.
4. Put the project URL and the **publishable** key in `config.js`. That key is meant to be public, because the rules in `schema.sql` limit each person to their own rows. Never add a secret key to this repository.
