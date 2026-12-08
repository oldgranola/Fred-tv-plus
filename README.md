# Fred TV Plus
### A personal, unofficial modification of [Fred TV](https://github.com/Fredolx/open-tv) (formerly Open TV) by Frederic Lachapelle ([@Fredolx](https://github.com/Fredolx))

Fred TV Plus adds custom channel lists (in addition to Favorites) for my own experimental use. I am not the author of Fred TV and this fork is not affiliated with or endorsed by Fredolx.

- The custom lists feature is only in this fork. It is not in the official Flathub, AUR, Microsoft Store, App Store or Google Play versions.
- **Everything below this section is copied from the original Fred TV README.** The store links, features, donation requests and crypto addresses all belong to Fredolx and his project, not to me.

Completely rewritten to accommodate new features and to be even speedier, Fred TV has been carefully crafted to deliver the best IPTV experience.

<a href="https://apps.microsoft.com/detail/9PBWX3RKR1QX?launch=true&mode=mini">
	<img src="https://get.microsoft.com/images/en-us%20dark.svg" width="350"/>
</a>
<a href="https://flathub.org/apps/dev.fredol.open-tv">
  <img src="https://dl.flathub.org/assets/badges/flathub-badge-en.svg" width="300"/>
</a>
<a href="https://aur.archlinux.org/packages/open-tv-bin">
  <img src="https://raw.githubusercontent.com/Fredolx/open-tv/refs/heads/main/readme_imgs/aur-open-tv.svg" width="350" />
</a>
<a href="https://apps.apple.com/ca/app/open-tv-open-source-iptv/id6742751800">
  <img src="https://raw.githubusercontent.com/Fredolx/open-tv/refs/heads/main/readme_imgs/app-store.svg" width=300 />
</a>
<a href="https://play.google.com/store/apps/details?id=dev.fredol.open_tv">
  <img src="https://raw.githubusercontent.com/Fredolx/open-tv/refs/heads/main/readme_imgs/gplay.png">
</a>

## Support the original developer, Fredolx

> **Note from the Fred TV Plus fork:** the appeal below was written by **Fredolx**, the creator of Fred TV. Donations through these links go to **him** and support **his** work on the original project at [github.com/Fredolx/open-tv](https://github.com/Fredolx/open-tv). They do not support this fork, and I do not accept donations for it.

*Quoted from the original Fred TV README:*

> **This project NEEDS your help. Please consider donating on [Github](https://github.com/sponsors/Fredolx), [Paypal](https://paypal.me/fredolx) or directly by [crypto](#donate-crypto-to-fredolx-the-original-developer)**
>
> I've been developing and maintaining this project alone and for entirely for free over the past 2 years. I am in dire need of support to continue developing this project. I've never added annoying donation pop-ups or anything of the sort to make sure you have the fastest and cleanest IPTV experience and I'm committed to keep this project FREE & OPEN-SOURCE. To keep that commitment, I need your support!
>
> *Fredolx, author of Fred TV*

![Image of the app](https://github.com/Fredolx/open-tv/blob/main/screenshots/demo1.png)

## Features:
- Import your IPTV channels from any source (M3U File, M3U link, Xtream) 🗃️
- Record while watching 🎥
- Multi IPTV sources 🎊
- Control the UI from a TV remote 📺
- Super low RAM usage, crazy speeds, and instant search 🚅
- Refresh your sources when you need it 🔄
- Add channels to favorites 🌟
- Make your own custom channels
- Share your custom channels with friends
- Re-stream channels to friends or other devices (phone, tv)

## Prerequisites
If you are on Windows or use the flatpak on Linux; SKIP THIS PART. 

The app depends on mpv, ffmpeg and yt-dlp. 
If you are on MacOS, you must use Brew or MacPorts to install those dependencies. 

On Fedora, you must add rpmfusion to install those packages.

On Debian or LTS distro, I would strongly suggest using a backport for yt-dlp.

The Windows build **comes with mpv included** (.msi), but you can still install mpv from a package manager of your choice to always have the latest version installed

```
brew install mpv ffmpeg yt-dlp #MacOS
sudo dnf install mpv ffmpeg yt-dlp #Fedora
sudo zypper install mpv ffmpeg yt-dlp #OpenSUSE
sudo pacman -Syu mpv ffmpeg yt-dlp #Arch
sudo apt install mpv ffmpeg yt-dlp #Debian/Ubuntu
scoop install mpv ffmpeg yt-dlp # Windows
choco install mpv ffmpeg yt-dlp # Windows alternative
```

## Docker
You can install Fred TV using Docker. It wouldn't necessarily be the recommended way to install it, but it's now possible.
You should always install Fred TV from either Releases or Flatpak on Linux.

For Nvidia GPUs:
```
docker run --rm -it \
  --net=host \
  --env="DISPLAY" \
  --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
  --volume="$HOME/.Xauthority:/root/.Xauthority:rw" \
  --volume="$HOME/.local/share/open-tv:/root/.local/share/open-tv" \
  --gpus all \
  ghcr.io/fredolx/open-tv:latest
```
For everyone else (Intel, AMD):
```
docker run --rm -it \
  --net=host \
  --env="DISPLAY" \
  --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
  --volume="$HOME/.Xauthority:/root/.Xauthority:rw" \
  --volume="$HOME/.local/share/open-tv:/root/.local/share/open-tv" \
  --device /dev/dri \
  ghcr.io/fredolx/open-tv:latest
```


## Feedback

Please send feedback to the right place, depending on what it is about:

**Fred TV Plus (this fork):** for the custom lists feature, or the updated Fred TV Plus Flatpak (installing, starting, playback in the Flatpak build), use this repository:
- Bug reports and problems: [Fred TV Plus Issues](https://github.com/oldgranola/Fred-tv-plus/issues)
- Questions and ideas: [Fred TV Plus Discussions](https://github.com/oldgranola/Fred-tv-plus/discussions)

**Fred TV (the original app):** for everything else, and for anything you also see in the official Fred TV releases, use Fredolx's repository. The original README says:

> Feel free to submit any kind of feedback by creating a new issue at the current fred-tv maintainer's git https://github.com/fredolx/open-tv

Please do not report problems with Fred TV Plus to Fredolx; he does not maintain this fork.

## Hotkeys
* F1: Help
* Ctrl + a: Show all channels
* Ctrl + s: Show categories
* Ctrl + d: Show favorites
* Ctrl + f: Search
* Ctrl + q: Enable/Disable livestreams
* Ctrl + w: Enable/Disable movies
* Ctrl + e: Enable/Disable series
* Backspace/Esc: Go back
* Arrow keys/Tab/Shift+Tab: Navigation

If you have a tv remote or air mouse that has slightly different bindings for general nav (back, up, down, left, right),
please open an issue and I will add them if it's feasible. Otherwise, you can still use hwdb to make them match Fred TV's bindings.

*Note from the Fred TV Plus fork: the paragraph above is from Fredolx's original README. "I" means Fredolx, and requests for new remote bindings should go to [his repository's issues](https://github.com/Fredolx/open-tv/issues), not to this fork.*

## Settings explained

**Stream Caching**

Why enabling:
  - If you have a slow internet connection/IPTV provider causing the stream to pause often

Why disabling: 
  - If the stream often drops completely. It will prevent the stream from jumping too far ahead/behind
  - If you have a good internet/provider and want lower latency
  - Can prevent some weird bugs/slowdowns

## Donate Crypto to Fredolx (the original developer)

These addresses belong to **Fredolx**, the author of Fred TV, and are copied unchanged from his README. Donations go to him for his work on [Fred TV](https://github.com/Fredolx/open-tv), not to this fork.

BTC:
```
bc1q7v27u4mrxhtqzl97pcp4vl52npss760epsheu3
```

ETH:
```
0x171D5B628eff75c98c141aD5584FffA209274365
```

LTC:
```
ltc1qzxgp2grt9ayvpv0dur7lgzgf88yp09h2ytmga0
```

BCH:
```
bitcoincash:qz4mauqyytkvhp9yze0qhgn2nnlv4z5glckyysxg2n
```

SOL:
```
AM7roSrxBKrS5mG7q6aXnQHZKh3ArtBxvG3x1B1VjKhj
```

BNB:
```
0x0C8C5217a8044b3736aD82CCFB9f099597b65253
```

## Disclaimer

### Fred TV Plus (this fork)

Fred TV Plus is an unofficial, personal modification of Fred TV, made for my own experimental use and shared as-is, without warranty, under the same GNU General Public License v2 as the original (see [LICENSE](LICENSE)). The name "Fred TV Plus" refers only to this fork. It is not affiliated with, endorsed by, or supported by Fredolx, and it is unrelated to any other software or products with similar names. Like the original, Fred TV Plus is only a player: it does not provide any IPTV channels or content.

### Fred TV (the original, by Fredolx)

*Quoted from the original Fred TV README:*

> Fred TV is an independent open-source project created to provide a fast and powerful IPTV experience. The name "Fred TV" is used solely to represent this specific software and its purpose as described in the project documentation. Any other software, applications, or products bearing the same or similar name are unrelated to this project. Any resemblance to other software or applications is purely coincidental and unintended. We do not intend to cause confusion or imply affiliation with any other products or organizations that may share a similar name.
