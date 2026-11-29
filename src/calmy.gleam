import gleam/int
import gleam/io
import gleam/list
import gleam/string

/// Time taken for a frame to change (ms)
const animation_speed = 350
/// Characters used for steam generation
const steam_chars = ["#", "#", "*", ":", " ", " "]

const esc = "\u{001b}"
const clear_screen = esc <> "[2J" <> esc <> "[H"
const hide_cursor = esc <> "[?25l"
const sync_start = esc <> "[?2026h"
const sync_end = esc <> "[?2026l"

fn cursor_up(lines: Int) -> String {
  esc <> "[" <> int.to_string(lines) <> "A"
}

fn random_char(chars: List(String)) -> String {
  let len = list.length(chars)
  let idx = int.random(len)
  case list.drop(chars, idx) {
    [first, ..] -> first
    [] -> " "
  }
}

fn generate_steam_row(width: Int, chars: List(String)) -> String {
  case width <= 0 {
    True -> ""
    False -> random_char(chars) <> generate_steam_row(width - 1, chars)
  }
}

fn new_steam_row() -> String {
  "    " <> generate_steam_row(3, steam_chars) <> "  "
}

fn build_mug(top_steam: String, bottom_steam: String) -> List(String) {
  [
    top_steam,
    bottom_steam,
    "  _.---. ",
    "( |`---'|",
    " \\|     |",
    "  `*___*'",
  ]
}

pub fn main() {
  io.print(clear_screen <> hide_cursor)
  animate(new_steam_row(), new_steam_row())
}

fn animate(top_steam: String, bottom_steam: String) -> Nil {
  let frame =
    build_mug(top_steam, bottom_steam)
    |> list.map(fn(line) { "  " <> line })
    |> string.join("\n")

  io.println(sync_start <> frame <> sync_end)

  sleep(animation_speed)

  io.print(cursor_up(6))
  animate(bottom_steam, new_steam_row())
}

@external(erlang, "timer", "sleep")
fn sleep(ms: Int) -> Nil
