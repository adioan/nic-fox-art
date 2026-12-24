# nic_fox art website: plan

2026-12-18 · Adrian N

A small website that shows nic_fox's pencil drawings and sends visitors to her Instagram. Adi builds and runs it. Claude sessions help with the files.

Status (2026-12-24): the site is live at https://adioan.github.io/nic-fox-art/, hidden from search, with 14 real photos. Grogu and Scrat still use Instagram screenshots.

## Next steps

Do these in order. Steps marked "Adi" need him. Claude can do the others in a session.

1. Adi: photograph the drawings and write the notes, following `docs/PHOTOS.md`.
2. Add the photos: run `tools/add-photos.ps1`, then fill in each new `index.md` from the notes. Real photos replace the Instagram screenshots of the puffin, Grogu and Scrat.
3. Done 2026-12-24. Adi: choose which originals go on the home page. Set `featured: true` on those, and give the one for the big top picture the lowest `weight`.
4. Done 2026-12-24. The duckling, the hippo, and Dug and Russell have no photo, so `draft: true` in their `index.md` keeps them off the site. To bring one back, add its photo and delete that line.
5. Done 2026-12-24. Check the site: open it on a phone and a laptop, and run Hallmark's checker (`_tools/skills/hallmark/scripts/sloplint.mjs` in Adi's vault) on a build. Fix what it finds.
6. Adi: review the site with nic_fox. She chooses which drawings stay, her name on the site, and the About text. Then update the site to match.
7. After she agrees: follow "Show the site in search" below. She may also want the link in her Instagram bio.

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
| 2026-12-18 | The repo and the site are public, but the site is hidden from search until she agrees. | Adi wanted a link that is easy to open. GitHub Pages needs a public repo on a free account. |

## Rules for every session

- Keep the site hidden from search until nic_fox agrees: `hideFromSearch = true` in `hugo.toml`. Never set it to `false`, and never share the link, without Adi's word.
- The repo is public, so anyone can download its files. Shrink every photo to 1600 px on the longest side before it goes in the repo. The site itself publishes only resized copies (the `cascade` setting in `hugo.toml`).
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

- [ ] 1. Photos: Adi photographs 10 to 20 originals and a few fan art pieces, following `docs/PHOTOS.md`.
- [x] 2. Look: Looseleaf studied, three looks compared, look C chosen.
- [x] 3. Design check: a Hallmark audit (2026-12-18) found six small faults, all fixed. Hallmark's checker reports no failures.
- [x] 4. Build: Home, Work, a page per drawing, Fan art and About, in this repo. Grogu, Scrat and the puffin use Instagram screenshots as stand-ins. The other drawings show a "Picture to come" box.
- [x] 5. This plan in the repo.
- [ ] 6. Review with nic_fox. She chooses which drawings stay, her name on the site and the About text.
- [x] 7. Publish: the site went live early, on 2026-12-18, hidden from search (Adi). After she agrees, follow "Show the site in search" below.
- [ ] 8. Later, if she wants: her own GitHub account, her own domain, or Sveltia CMS so she can add drawings herself.

## Add a drawing

Follow `docs/PHOTOS.md`. It covers taking the photo, the notes to write down, and the script `tools/add-photos.ps1`. The script shrinks each photo, removes its hidden data and puts it in the right folder.

Each drawing is one folder in `content/work/` (originals) or `content/fan-art/`, holding `image.jpg` and `index.md`. In `index.md`, `featured: true` shows the drawing on the home page. The first featured original by `weight` (lowest number first) is the big picture at the top.

## The live site

The site is at https://adioan.github.io/nic-fox-art/. Every push to `main` builds it and publishes it, in about a minute. To publish again without a change, click the **Actions** tab, then **Build and publish Hugo site**, then **Run workflow**.

## Show the site in search

Do this only after nic_fox agrees.

1. Open `hugo.toml` and change `hideFromSearch = true` to `hideFromSearch = false`.
2. Commit and push.
3. Wait about a minute, then open https://adioan.github.io/nic-fox-art/. The page looks the same. Search engines can now list it.

## Open questions

1. Which originals go on the home page. This waits for the photos.
2. What the About page says, and whether it has a photo. She writes it.

## Sources

- Looseleaf, the hand-drawn style the look started from, and the source of Kevin Sans: https://github.com/kevintngo/looseleaf (MIT licence).
- Hallmark design skill: Adi's vault, `_tools/skills/hallmark/`.
