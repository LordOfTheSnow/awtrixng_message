# @name    Message
# @desc    Scrolling message with a fixed Icon on the left, gradient and rainbow colors.
# @author  LordOfTheSnow
# @version 1.0.0
# @display 52x16
# @icons   info01-16x16
# @config  message      text   "Message"          default="Attention please! This is an announcement." help="The text that scrolls past. Empty = the app skips its turn"
# @config  repeats      number "Repeats"          default=2 min=1 max=20 help="Minimum number of Run-throughs per turn. The turn also lasts at least the clock's app time"
# @config  scroll_speed slider "Scroll speed"     default=50 min=1 max=100
# @config  font_name    select "Font"             default=matrix-chunky8 options=small,large,matrix-chunky6,matrix-chunky6x,matrix-light6,matrix-light6x,matrix-chunky8,matrix-chunky8x,matrix-chunky8x6,matrix-light8,matrix-light8x,matrix-light8x6
# @config  upper        bool   "Uppercase"        default=false help="Show the Message in capitals"
# @config  icon_name    text   "Icon"             default=info01-16x16 maxlen=32 group="Icon" help="Name of an installed 16x16 icon. Empty = no Icon, the Message uses the full width"
# @config  divider      bool   "Divider line"     default=false group="Icon" help="Vertical line between the Icon and the Message"
# @config  divider_c    color  "Divider color"    default=#404040 group="Icon"
# @config  mode         select "Color mode"       default=Single options=Single,StaticGradient,RunningGradient,Rainbow group="Colors"
# @config  color        color  "Text color"       default=#FFFFFF group="Colors" help="Used by Single"
# @config  grad1        color  "Gradient color 1" default=#FFD000 group="Colors" help="Used by StaticGradient and RunningGradient"
# @config  grad2        color  "Gradient color 2" default=#FF3000 group="Colors"
# @config  grad3        color  "Gradient color 3" default=#C000FF group="Colors"
# @config  color_speed  slider "Color speed"      default=50 min=1 max=100 group="Colors" help="How fast RunningGradient and Rainbow flow"
# @config  bg           color  "Background color" default=#000000

import string

# Width of the Icon slot; the Divider sits in the column right after it.
var ICON_W = 16

class Message
  # settings
  var msg, repeats, pxps, fnt, base_y, icon_name, divider, divider_c
  var mode, color, palette, flow, bg
  # Text Area: first column and width; Message ink width (nil until measured)
  var ax, aw, tw
  # turn state
  var start, finished, icon_ok, app_ms

  def init()
    var m = str(store.get("message", ""))
    if store.get("upper", false)
      m = string.toupper(m)
    end
    self.msg = m
    self.repeats = clamp(num(store.get("repeats", 2), 2), 1, 20)
    var s = clamp(num(store.get("scroll_speed", 50), 50), 1, 100)
    self.pxps = 5.0 + s * 0.4                      # pixels per second, 5.4 .. 45
    self.fnt = store.get("font_name", "matrix-chunky8")
    self.base_y = self.baseline(self.fnt)
    self.icon_name = str(store.get("icon_name", "info01-16x16"))
    self.divider = store.get("divider", false)
    self.divider_c = store.get("divider_c", 0x404040)
    self.mode = store.get("mode", "Single")
    self.color = store.get("color", 0xFFFFFF)
    var g1 = store.get("grad1", 0xFFD000)
    var g2 = store.get("grad2", 0xFF3000)
    var g3 = store.get("grad3", 0xC000FF)
    var cs = clamp(num(store.get("color_speed", 50), 50), 1, 100)
    self.flow = cs / 100.0                         # palette passes per second, 0.01 .. 1
    if self.mode == "StaticGradient"
      self.palette = [g1, g2, g3]
    elif self.mode == "RunningGradient"
      self.palette = [g1, g2, g3, g1]              # back to color 1: no seam while flowing
    elif self.mode == "Rainbow"
      self.palette = "Rainbow"
    end
    self.bg = store.get("bg", 0x000000)
    self.icon_ok = size(self.icon_name) > 0
    self.tw = nil
    self.start = now_ms()
    self.finished = false
    self.app_ms = 7000
    self.layout()
  end

  # Baseline that centers the capitals vertically in 16 rows.
  def baseline(f)
    if f == "small" || f == "large"  return 10  end
    if string.find(f, "8") >= 0  return 12  end
    return 11
  end

  def layout()
    if self.icon_ok
      self.ax = ICON_W + 1
    else
      self.ax = 0
    end
    self.aw = width() - self.ax
  end

  def should_show()
    return size(self.msg) > 0
  end

  # Normally the script ends the turn itself with rotation.next() after the last
  # Run-through; this is only the fallback if that does not happen.
  def duration()
    if self.tw == nil  return 600000  end
    var run_ms = int((self.aw + self.tw) * 1000.0 / self.pxps)
    var n = self.repeats
    while n * run_ms < self.app_ms  n += 1  end
    return n * run_ms + 3000
  end

  def on_show()
    self.start = now_ms()
    self.finished = false
    self.app_ms = num(settings.get("appDurationMs"), 7000)
    self.icon_ok = size(self.icon_name) > 0
    self.layout()
  end

  def draw()
    clear(self.bg)
    font(self.fnt)
    if self.tw == nil
      self.tw = text_ink_width(self.msg)
    end

    if !self.finished
      var run_len = self.aw + self.tw
      var pos = int((now_ms() - self.start) * self.pxps / 1000.0)
      var run = pos / run_len
      if run >= self.repeats && run * run_len * 1000.0 / self.pxps >= self.app_ms
        self.finished = true
        rotation.next()
      else
        var x = self.ax + self.aw - (pos % run_len)
        self.draw_message(x)
      end
    end

    if self.icon_ok
      rect_fill(0, 0, self.ax, height(), self.bg)  # hide text scrolled under the Icon
      if self.divider
        line(ICON_W, 0, ICON_W, height() - 1, self.divider_c)
      end
      if !icon(self.icon_name, 0, 0)
        self.icon_ok = false                       # missing Icon: full width from the next frame
        self.layout()
      end
    end
  end

  def draw_message(x)
    if self.mode == "Single"
      text(x, self.base_y, self.msg, self.color)
    elif self.mode == "StaticGradient"
      ramp_text(x, self.base_y, self.msg, self.palette, 0, 0)
    else
      ramp_text(x, self.base_y, self.msg, self.palette, 0, self.flow)
    end
  end
end

return Message()
