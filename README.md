# Borbie’s Garden

Grow lilies, carnations and bouquets in glowing ASCII code, turn them around in 3D, keep them in a garden and send them to someone.

## Get BorbiesGarden.dmg and BorbiesGarden.apk

GitHub builds both files for free. You do this once, and it takes about 10 minutes.

1. Sign in at **github.com** (or make a free account) and click **New repository**. Name it `borbies-garden`, choose **Public** so the person you send flowers to can download it too, and click **Create repository**.
2. On the next page click **uploading an existing file**. Drag in everything inside this `borbies-garden` folder: the files *and* the folders. Then click **Commit changes**.
3. Open the **Actions** tab and wait for **Build apps** to show a green tick (about 10 minutes).
   If the Actions tab says there are no workflows, the hidden `.github` folder didn't upload. Click *Add file → Create new file*, type the name `.github/workflows/build-apps.yml`, paste in that file's contents from this folder, and commit.
4. Your downloads are on the repository's **Releases** page. These two links always give the newest version (put your GitHub username in):

   - Mac: `https://github.com/YOUR-USERNAME/borbies-garden/releases/latest/download/BorbiesGarden.dmg`
   - Android: `https://github.com/YOUR-USERNAME/borbies-garden/releases/latest/download/BorbiesGarden.apk`

Whenever you change something and upload it again, GitHub makes a new version, and the same links give the new one.

### Installing on a Mac

1. Open `BorbiesGarden.dmg` and drag **Borbie’s Garden** onto **Applications**.
2. The first time you open it, macOS says it can't check the app, because the app isn't registered with Apple (that needs a paid Apple developer account). Click **Done**.
3. Open **System Settings → Privacy & Security**, scroll down, click **Open Anyway** next to Borbie’s Garden, and confirm. After that it opens normally.

### Installing on Android

1. Open `BorbiesGarden.apk` on the phone (from Downloads, Chrome or Messenger).
2. Android asks you to allow installing apps from that source. Allow it once, then tap **Install**.
3. Updates install over the old version and keep the garden.

On Android, **Send** opens the normal share sheet (Messenger and so on), **Save image** puts the picture in *Pictures/Borbies Garden*, and sharing a flower code *to* the app opens that flower.

---

## Other ways

**Install it as a web app (no building).** Drag the `web` folder onto **https://app.netlify.com/drop** to get a free web address. Open it, then:
- **Android (Chrome):** tap **Install as app** in the header, or ⋮ → *Install app*.
- **Mac (Safari):** *File → Add to Dock*. **iPhone (Safari):** Share → *Add to Home Screen*.

It works offline, and flower links sent from it open without Claude.

**Build on your own computer.**
- Android: in Android Studio, *File → Open* the `android` folder, then *Build → Build App Bundle(s) / APK(s) → Build APK(s)*. Copy `web/index.html` into `android/app/src/main/assets/` first if you changed it.
- Mac: in Terminal, run `xcode-select --install` once, then `./mac/build-mac.sh`. The app and the `.dmg` appear in `mac/build/`.

## Good to know

- Each installed copy keeps its own garden on that device. To move flowers between them, send them as flower codes, or use **Import → Garden backup**.
- The whole app is one file, `web/index.html`. The build copies it into the Mac and Android apps.
- If you host the web version, put its address in `HOSTED_URL` near the top of the script in `web/index.html`, for example `const HOSTED_URL='https://borbies-garden.netlify.app/';`. Flowers sent from the Mac and Android apps then come with a link as well as a code.
- `android/app/borbie.keystore` signs the Android app so updates keep working. It's fine for sharing with friends. Make your own private key before putting the app on the Play Store.
