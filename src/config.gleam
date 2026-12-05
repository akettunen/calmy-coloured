import gleam/string.{pad_end}
import gleam_community/ansi
import sysinfo

/// Current version, keep in sync with `gleam.toml`
pub const version = "1.3.1"

/// Time taken for a frame to change (ms)
pub const animation_speed = 350

/// Characters used for steam generation
pub const steam_chars = ["#", "*", ":", "°", "·", ".", " ", " ", " "]

/// A collection of quotes, one of which is randomly
/// selected and displayed the next time the calmy is run
pub const quotes = [
  "take a deep breath...",
  "slow down and take a sip of your coffee...",
  "cozy moments, quiet mind...",
  "warm cup, calm thoughts...",
  "no rush, enjoy the stillness...",
  "let the world wait a little...",
  "breathe in, breathe out...",
]

/// How wide the entry label will be, taking into account the
/// addition of spaces at the end. I recommend calculating it
/// as follows: the longest entry label + two spaces
const label_width = 8

/// Pads the label first, then colors it, so the invisible
/// color codes don't break the alignment
fn label(name: String) -> String {
  name
  |> pad_end(label_width, " ")
  |> ansi.hex(0x8b5a2b)
  |> ansi.bold
}

/// Lines of info that will be displayed to the side of the mug
pub fn entries(quote: String) -> List(String) {
  [
    label("os") <> sysinfo.os(),
    label("kernel") <> sysinfo.kernel(),
    label("shell") <> sysinfo.shell(),
    label("uptime") <> sysinfo.uptime(),
    "",
    quote |> ansi.italic |> ansi.bold,
  ]
}
