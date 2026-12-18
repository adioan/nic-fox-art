# nic_fox art website: plan

2026-12-18 · Adrian N

A small website that shows nic_fox's pencil drawings and sends visitors to her Instagram. Adi builds and runs it. Claude sessions help with the files.

Status: the site is built with stand-in pictures. It waits for photos of the drawings.

## How to use this plan

This file is the master copy of the plan. It is for Adi and for any Claude session that works on the site.

- Read the rules below before you change anything.
- When a stage is done, tick its box here in the same change.
- Claude edits files in the local copy at `C:\Users\iO\Documents\GitHub\nic-fox-art`. Adi commits (saves a change in Git) and pushes (sends it to GitHub) in GitHub Desktop, unless he asks Claude to do it.
- If a step looks wrong, stop and say so. Don't redesign.

## Decisions

The site is not a shop. It sells nothing, so it has no prices and no contact form.

| Date | Decision | Why |
| --- | --- | --- |
| 2026-12-10 | Hugo (a tool that turns text files into a website) on GitHub Pages, like makinbug.uk. | Free hosting and almost no JavaScript. |
| 2026-12-10 | Originals first. Fan art gets its own page. | Her own drawings are the main work. |
| 2026-12-10 | Adi adds new drawings himself. No CMS (an editing app) for now. | Fewer parts to run. Sveltia CMS can come later. |
| 2026-12-10 | The name on the site is nic_fox. | Her Instagram handle. She can change it. |
| 2026-12-10 | The main action for visitors is to follow her on Instagram. | She shares new work there. |
| 2026-12-18 | Look C, "Mix": warm paper, dark text, Kevin Sans for her name and headings only. No accent colour: the menu underline is the text colour, and her name has no line under it. | Her drawings are mostly grey, so a quiet page lets them lead. |
| 2026-12-18 | Repo `adioan/nic-fox-art` on Adi's GitHub account. Address: adioan.github.io/nic-fox-art. | It can move to an account in her name later. |
| 2026-12-18 | The repo stays private until she agrees to publish. | GitHub Pages needs a public repo on a free account, and a public repo shows her drawings. |

## Rules for every session

- Publish nothing until nic_fox agrees. Never make the repo public or start the publish workflow without Adi's word.
- Her drawings belong to her. The MIT licence in `static/fonts/LICENSE-KevinSans.txt` covers only the Kevin Sans font. Keep the file beside the fonts, because the licence must travel with them, and never move it to the repo's root as `LICENSE`. The footer does not link to it (Adi, 2026-12-18).
- No Instagram embed, because it loads Meta tracking and needs a cookie banner. Use a plain link.
- No analytics, no cookies, no contact form, and no scripts or fonts loaded from other websites.
- Styles go in `static/css/site.css`. Every colour comes from the list at its top (`:root`). Spacing uses steps of 4 px.
- Every drawing has alt text (a short description for people who can't see the picture).
- Fan art always names the character, where it comes from and who owns it. Remove a piece if an owner asks.
- Never commit `public/`, `resources/_gen/` or `.hugo_build.lock`.
- Test with `hugo --gc --minify`. Use the Hugo version pinned in `.github/workflows/hugo.yml`, now 0.169.0. A clean build shows no warnings.
- British spelling and short, plain sentences. No em dashes or en dashes.

## Stages

- [ ] 1. Photos: Adi photographs 10 to 20 originals and a few fan art pieces. For each, he notes the title, the year, the medium and the size.
- [x] 2. Look: Looseleaf studied, three looks compared, look C chosen.
- [x] 3. Design check: a Hallmark audit (2026-12-18) found six small faults, all fixed. Hallmark's checker reports no failures.
- [x] 4. Build: Home, Work, a page per drawing, Fan art and About, in this repo. Grogu, Scrat and the puffin use Instagram screenshots as stand-ins. The other drawings show a "Picture to come" box.
- [x] 5. This plan in the repo.
- [ ] 6. Review with nic_fox. She chooses which drawings stay, her name on the site and the About text.
- [ ] 7. Publish, only after she agrees. Steps are in "Publish the site" below.
- [ ] 8. Later, if she wants: her own GitHub account, her own domain, or Sveltia CMS so she can add drawings herself.

## Add a drawing

Each drawing is one folder in `content/work/` (originals) or `content/fan-art/`.

1. Copy a folder that is already there, such as `content/work/hippo/`.
2. Rename the copy with the drawing's name in lower case, with hyphens between the words, for example `content/work/fox-in-a-scarf/`.
3. Put the photo in the folder and name it `image.jpg`.
4. Open `index.md` in the folder and fill in the details at the top: `title`, `year`, `medium`, `size` and `alt`. Fan art also needs `character`, `source` and `owner`.
5. Set `featured: true` to show the drawing on the home page. The first featured original by `weight` (lowest number first) is the big picture at the top.
6. Run `hugo server` and open http://localhost:1313/ to check the page.

Hugo makes smaller copies of each photo, at most 1600 px on the longest side. The site never shows the full-size file.

## Publish the site

Do these steps only after nic_fox agrees.

1. On GitHub, open the repo and click **Settings**.
2. Under **Danger Zone**, click **Change visibility** and make the repo public.
3. Click **Pages**. Under **Source**, select **GitHub Actions**.
4. Click the **Actions** tab, then **Build and publish Hugo site**, then **Run workflow**.
5. Wait about a minute, then open https://adioan.github.io/nic-fox-art/. You should see the home page with her drawing at the top.

After the first publish, each later change goes live only when you click **Run workflow** again. Every push still runs a build as a check.

## Open questions

1. Which originals go on the home page. This waits for the photos.
2. What the About page says, and whether it has a photo. She writes it.

## Sources

- Looseleaf, the hand-drawn style the look started from, and the source of Kevin Sans: https://github.com/kevintngo/looseleaf (MIT licence).
- Hallmark design skill: Adi's vault, `_tools/skills/hallmark/`.
