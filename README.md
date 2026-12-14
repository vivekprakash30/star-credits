# ⭐ My Star Credits

A simple daily credit tracker to help build good habits. Open the page, tick what was done today, and press **Save my day**.

## Rules

| Activity | Credit |
| --- | --- |
| Beast Academy: each full hour | +25¢ |
| One competition paper (Math Kangaroo, ICM, Olympiad, …) | +25¢ each |
| Daily routine: brush + restroom + read 15 minutes (all three) | +25¢ |
| Discipline issue that day | −25¢ |

The page shows the balance still to be paid, this week's total, the day streak (days in a row with a positive total), the best day, a 14-day chart and the full history. Tap a history row to correct a day.

## Parent area

- The first PIN entered becomes the parent PIN.
- **Record a payout** when you pay her; the balance goes down by that amount.
- **Download / Restore backup** saves the data as a JSON file.

## Where the data is stored

By default the data is saved in the browser (localStorage) on the device she uses. To keep it in GitHub too:

1. On GitHub: **Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token**.
2. Repository access: **Only select repositories** → this repo. Permissions: **Contents → Read and write**.
3. In the app's Parent area, enter `owner/repo` and the token, then **Save settings**.

Every save then writes `data.json` to the repo, and opening the page on another device loads it.
The token is kept only in that browser; use a token limited to this one repo.

## Hosting on GitHub Pages

1. Create a new repository on GitHub and push this folder to it.
2. Repo **Settings → Pages → Source: Deploy from a branch → `main` / root**.
3. Open `https://<your-username>.github.io/<repo-name>/` on her tablet or laptop and bookmark it.
