# Message app

A scrolling message for a 52×16 AWTRIX NG clock: a fixed Icon on the left and a Message that scrolls past it a set number of times.

## Layout

**Icon**:
The fixed, non-scrolling 16×16 picture at the left edge of the display. It is optional; without it the Text Area covers the whole display.
_Avoid_: logo, image

**Divider**:
The optional one-pixel vertical line between the Icon and the Text Area.
_Avoid_: separator, border

**Text Area**:
The part of the display the Message scrolls through: everything right of the Icon and Divider, or the whole display when there is no Icon.
_Avoid_: ticker area, viewport

**Background**:
The color behind the Message and Icon, everywhere nothing else is drawn.

## Message and timing

**Message**:
The text that scrolls through the Text Area, as entered by the user. The app has the same name; call that "the app" or "the Message app".
_Avoid_: text (alone), announcement, notification

**Run-through**:
One full pass of the Message: it enters the Text Area from the right edge and ends when its last letter has left at the left edge.
_Avoid_: run, repeat, pass, loop

**Repeats**:
The minimum number of Run-throughs in one Turn.
_Avoid_: loops, count

**Turn**:
One appearance of the app in the clock's rotation. A Turn lasts at least the set Repeats and at least the clock's app time, and always ends after a complete Run-through.
_Avoid_: cycle, session

## Colors

**Color Mode**:
How the Message is colored. One of:
- **Single color**: one fixed color for the whole Message.
- **Static gradient**: three colors spread from the first to the last letter of the Message, moving with it.
- **Running gradient**: the same three-color gradient, also flowing through the Message over time.
- **Rainbow**: the full color spectrum spread over the Message, flowing over time.
_Avoid_: animation, effect, style
