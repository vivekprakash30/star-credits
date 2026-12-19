# ⭐ My Star Credits

A simple daily credit tracker to help build good habits. Open the page, tick what was done today, and press **Save my day**.

Live app: https://vivekprakash30.github.io/star-credits/

## Rules

| Activity | Credit |
| --- | --- |
| Beast Academy: each full hour | +25¢ |
| One competition paper (Math Kangaroo, ICM, Olympiad, …) | +25¢ each |
| Daily routine: brush + restroom + read 15 minutes (all three) | +25¢ |
| Discipline issue that day | −25¢ |
| Great week: 5+ good days (Mon–Sun) | +50¢ bonus, automatic |
| Kindness bonus (given by a parent) | 25¢, 50¢ or $1 |

The page shows the balance still to be paid, this week's total, the day streak (days in a row with a positive total), the best day, a 14-day chart and the full history. Tap a history row to correct a day.

## Extras

- **Savings goal:** a parent sets what she is saving for; a progress bar shows the balance against it.
- **Badges:** 14 milestone badges (streaks, Beast Academy hours, papers, routine, great weeks, kindness).
- **Locked past days:** today and yesterday are open; older days need the parent PIN.
- **Book reading log:** book title and minutes read each day, just for fun (no credit; reading is already part of the routine). Shows in history, the monthly report and two reading badges.
- **Monthly report:** totals per month, with a printable report card.
- **Shared parent PIN:** stored (hashed) in the database, so it is the same on every device.

## Where the data is stored

Every save goes to a free **Supabase** database (PostgreSQL) online. Clearing the browser, a crash or a new device does not lose anything: sign in again and it is all there. Only the family login can read or change the data.

## One-time setup

1. Sign up at https://supabase.com and create a new project (free plan).
2. In the project, open **SQL Editor → New query**, paste the contents of [`supabase/schema.sql`](supabase/schema.sql) and press **Run**. (Already set up earlier? Run [`supabase/upgrade_2.sql`](supabase/upgrade_2.sql) and then [`supabase/upgrade_3.sql`](supabase/upgrade_3.sql) instead.)
3. Open **Authentication → Users → Add user → Create new user**. Enter the family email and a password, and tick **Auto Confirm User**.
4. Open **Project Settings → API** (or **API Keys**) and copy the **Project URL** and the **publishable / anon** key into [`config.js`](config.js). Never use the `secret` / `service_role` key.
5. Commit and push. Open the app, sign in once on each device.

## Parent area

- The first PIN entered becomes the parent PIN on all devices; change it in the Parent area.
- **Kindness bonus**, **Savings goal**, and unlocking older days.
- **Record a payout** when you pay her; the balance goes down by that amount.
- **Download backup** saves everything as a JSON file; **Restore backup** puts it back into the database.
- **Sign out of this device** if the device is shared or given away.
