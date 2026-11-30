import sysinfo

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

/// Lines of info that will be displayed to the side of the mug
pub fn entries() -> List(String) {
  [
    "os      " <> sysinfo.os(),
    "kernel  " <> sysinfo.kernel(),
    "shell   " <> sysinfo.shell(),
    "uptime  " <> sysinfo.uptime(),
    "",
    sysinfo.motd(quotes),
  ]
}
