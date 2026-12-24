# Photograph a drawing and add it to the site

This guide takes one drawing from paper to the live site. Each drawing takes about five minutes. Do the photos in one go, then add them all at once.

## Before you start

- Take the drawing out of any frame. Glass reflects the window and the phone.
- Work in daylight, near a window, but out of direct sun. Daylight shows the paper as white. A lamp turns it yellow or grey.
- Turn off the flash. It makes a bright spot in the middle and flattens the pencil.
- On an iPhone, open **Settings**, select **Camera**, then **Formats**, and select **Most Compatible**. The photos are then JPG files, which the script can read. It skips the iPhone's usual HEIC files.

## Take the photo

1. Lay the drawing flat on a table, with the window to one side. Light from the side keeps the shadow of the phone and your hands off the paper.
2. Hold the phone flat, straight above the middle of the drawing. Keep it parallel to the table, so the edges of the paper stay straight on screen.
3. Step back a little and zoom in to 2x. A photo from further away bends the edges less.
4. Fill the screen with the drawing and leave a thin border of paper around it.
5. Tap the drawing on screen to focus, then take the photo. Take two, in case one is blurred.
6. Zoom in on the photo and check that the pencil lines are sharp.

## Tidy it on the phone

1. Open the photo and select **Edit**.
2. Crop to the edge of the paper, and straighten it if it leans.
3. If the paper looks grey, raise **Exposure** or **Brightness** a little, until the paper looks white but the light pencil lines still show.
4. Don't add a filter. The site shows the drawing as it is.

## Name it and take notes

Name each photo after its drawing, for example `fox in a scarf.jpg`. The script uses the name for the drawing's folder and title. To add a photo to a drawing already on the site, use its folder name: `hippo.jpg`, `duckling-in-a-hat.jpg`, `puffin-with-a-backpack.jpg`, `dug-and-russell.jpg`, `grogu.jpg` or `scrat.jpg`. The hippo, the duckling, and Dug and Russell are hidden until they have a photo. After you add one, delete the `draft: true` line in its `index.md`.

For each drawing, write down:

- the title, or a working title
- the year, if you know it
- the medium, for example "Graphite on paper" or "Coloured pencil on tan paper"
- the size, for example "A4" or "21 x 30 cm"
- for fan art: the character, the film or show, and who owns it, for example "Grogu, The Mandalorian, Lucasfilm"

## Add the photos to the site

1. Copy the photos to your laptop.
2. Put originals in `C:\Users\iO\Documents\GitHub\nic-fox-art\photos-inbox\work` and fan art in `C:\Users\iO\Documents\GitHub\nic-fox-art\photos-inbox\fan-art`. If the folders are missing, run the next step once and it makes them.
3. Run the script in PowerShell:

   ```powershell
   pwsh -File "C:\Users\iO\Documents\GitHub\nic-fox-art\tools\add-photos.ps1"
   ```

   You should see one line per photo. **NEW** means a new drawing. **UPDATED** means a new photo for a drawing already on the site. **SKIPPED** says why a photo was left out.
4. For each **NEW** line, open the drawing's `index.md` and fill in your notes. Rewrite `alt` to say what the drawing shows, for example "Pencil drawing of a fox in a striped scarf, looking back".
5. To put a drawing on the home page, set `featured: true` in its `index.md`.
6. In GitHub Desktop, write a short summary such as "Add six photos", click **Commit to main**, then click **Push origin**. The live site updates in about a minute.

You can also ask Claude to do steps 3 to 6 from your notes.

## What the script does to each photo

- Turns it the right way up.
- Shrinks it to 1600 px on the longest side. The repo is public, so full-size photos never go in it.
- Removes the hidden data phones add, such as the GPS location of your home.
- Saves it as `content/work/<name>/image.jpg` or `content/fan-art/<name>/image.jpg`, in place of any older picture.
- Moves your original to `photos-inbox\done`. Git ignores the whole `photos-inbox` folder, so originals stay on your laptop only.
