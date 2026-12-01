import gleam/string.{pad_end}
import sysinfo

/// Current version, keep in sync with `gleam.toml`
pub const version = "1.2.0"

/// Time taken for a frame to change (ms)
pub const animation_speed = 350

/// Characters used for steam generation
pub const steam_chars = ["#", "*", ":", "°", "·", ".", " ", " ", " "]

/// A collection of quotes, one of which is randomly
/// selected and displayed the next time the calmy is run
pub const quotes = [
  "take a deep breath...",
  "slow down and sip your tea",
  "cozy moments, quiet mind",
  "warm cup, calm thoughts",
  "no rush, enjoy the stillness",
  "let the world wait a little",
  "breathe in, breathe out",
]

/// How wide the entry label will be, taking into account the
/// addition of spaces at the end. I recommend calculating it
/// as follows: the longest entry label + two spaces
const label_width = 8

/// Lines of info that will be displayed to the side of the mug
pub fn entries() -> List(String) {
  // available entries:
  // user, hostname, os, kernel, shell, uptime, motd, de_wm
  [
    // pad_end("<label>", label_width, " ") <> sysinfo.<entry>()
    pad_end("os", label_width, " ") <> sysinfo.os(),
    pad_end("kernel", label_width, " ") <> sysinfo.kernel(),
    pad_end("shell", label_width, " ") <> sysinfo.shell(),
    pad_end("uptime", label_width, " ") <> sysinfo.uptime(),
    "",
    sysinfo.motd(quotes),
  ]
}
