# Message for AWTRIX NG

A scrolling message for the Ulanzi TC002 clock (52×16 pixels) running the [AWTRIX NG](https://blueforcer.github.io/awtrix-ng/tc002/) firmware.

A fixed icon sits at the left edge, and your message scrolls past it like a ticker: it comes in from the right and leaves on the left. The message runs through a set number of times each time the app comes up in the rotation. It can be one color, a gradient of three colors, a flowing gradient or a flowing rainbow.

![The message scrolling past the icon in a gradient from yellow to violet](img/message.gif)

| | |
|---|---|
| ![White text](img/single.png)<br>Single | ![Yellow to orange text](img/static-gradient.png)<br>StaticGradient |
| ![Violet to orange text](img/running-gradient.png)<br>RunningGradient | ![Green to blue text](img/rainbow.png)<br>Rainbow |
| ![Gray line between icon and text](img/divider.png)<br>Divider line | ![Text across the full width](img/no-icon.png)<br>No icon |

## Settings

On the device's web interface, open the **Apps** tab and click the gear icon next to the app.

| Setting | Choices | Default |
|---|---|---|
| Message | any text, up to 256 characters | "Attention please! This is an announcement." |
| Repeats | 1–20 | 2 |
| Scroll speed | 1–100 | 50 |
| Font | small, large, matrix-chunky6/6x/8/8x/8x6, matrix-light6/6x/8/8x/8x6 | matrix-chunky8 |
| Uppercase | on / off | off |
| Icon | name of an installed 16×16 icon, or empty | info01-16x16 |
| Divider line | on / off | off |
| Divider color | any | dark gray |
| Color mode | Single, StaticGradient, RunningGradient, Rainbow | Single |
| Text color (for Single) | any | white |
| Gradient colors 1–3 | any | yellow, red-orange, violet |
| Color speed (for RunningGradient and Rainbow) | 1–100 | 50 |
| Background color | any | black |

**How long it stays on screen.** Each turn shows the message at least *Repeats* times and at least for the clock's app time (7 seconds unless you changed it). A turn always ends after the message has scrolled all the way out, never in the middle. A short message therefore runs more often than *Repeats* to fill the app time.

**Icon.** The icon takes the first 16 columns. Leave the setting empty, or name an icon that is not installed, and the message uses the full width.

**Empty message.** With no message, the app skips its turn in the rotation.

**Gradients** stretch from the first to the last letter of the message and move with it. RunningGradient and Rainbow also flow through the text.

## Install

**From the AWTRIX Hub**: get [Message](https://awtrix.de/script/472P5v7fhZUZ) there. This is the easiest way.

**From this repo**, with the upload script (needs `bash`, `curl` and `python3`):

```sh
cp .env.example .env     # then set AWTRIX_HOST to your clock's hostname or IP
./upload.sh
```

The script installs [message.be](message.be) as the app `Message` and prints any error the clock reports. Run it again after each change; your settings on the clock are kept.

**By hand**: paste the contents of [message.be](message.be) into the script editor of the AWTRIX NG web interface and save.

The default icon, `info01-16x16`, comes from the AWTRIX Hub. If it is not on your clock, install it with **Install icons** on the **Apps** tab, or set the Icon setting to another installed icon.

## Repository

| Path | What it is |
|---|---|
| [message.be](message.be) | The script (Berry). |
| [upload.sh](upload.sh) | Installs the script on a clock over its HTTP API. |
| [.env.example](.env.example) | Template for `.env`, which holds your clock's address and is not committed. |
| [img/](img/) | Screenshots and the animation, recorded from a clock. |
| [GLOSSARY.md](GLOSSARY.md) | Names of the display's parts, timing and color modes, as used in the code and settings. |
| [CHANGELOG.md](CHANGELOG.md) | Changes per version. |
| [doc/releasing.md](doc/releasing.md) | How to release a new version. |
| [doc/publishing.md](doc/publishing.md) | What to enter in the AWTRIX Hub "Share a script" form. |

The script only runs on 52×16 displays; it does not fit the 32×8 TC001.

## License

[MIT](LICENSE)
