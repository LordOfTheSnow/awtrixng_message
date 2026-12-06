# Publishing on the AWTRIX Hub

The fields of the "Share a script" form on awtrix.de, with the content to enter.

## 1. What it does

**Name**

```
Announce
```

**Published as**: filled in automatically from your account (LordOfTheSnow).

**Short description**

```
A scrolling announcement with a fixed icon, in one color, a gradient or a rainbow.
```

**Description and setup** (Markdown)

```markdown
A scrolling announcement, like a ticker at a station. An icon stays at the
left edge while your message scrolls past it, coming in from the right and
leaving on the left.

Each time the app comes up, the message runs through a set number of times
(at least as long as the clock's app time), and the app moves on only after
the message has fully scrolled out.

Install it, then enter your message in the settings. The default icon
`alarm-3` is installed with the script.

### Settings

Open the **Apps** tab and click the gear icon next to the app.

**Message**
- Message text, Repeats, Scroll speed
- Font (12 fonts, 5 to 8 pixels tall) and an Uppercase switch

**Icon**
- Name of any installed 16×16 icon; leave it empty for a full-width message
- Divider line between icon and message, with its own color

**Colors**
- Color mode: Single, StaticGradient, RunningGradient or Rainbow
- Text color (Single) and three gradient colors
- Color speed for RunningGradient and Rainbow
- Background color
```

## 2. Where it runs

**Topic**

```
Notifications
```

## 3. Code

**Code**: upload [announce.be](../announce.be) with **Upload a file**, or paste its contents.

**Made for**: Only the TC002 (52×16). The layout is made for 52×16 and does not fit 32×8.

**Needs**: Nothing extra. Icon: `alarm-3` (declared in `# @icons`).

**Add a version for another clock**: not needed.

## 4. Pictures

Not made yet. Record them once the final default icon is on the Hub.
