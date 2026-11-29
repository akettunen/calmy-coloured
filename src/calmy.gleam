import gleam/int
import gleam/io
import gleam/list
import gleam/string

import ansi
import sysinfo

/// Time taken for a frame to change (ms)
const animation_speed = 350
/// Characters used for steam generation
const steam_chars = ["#", "#", "*", ":", " ", " "]

fn cursor_up(lines: Int) -> String {
  ansi.esc <> "[" <> int.to_string(lines) <> "A"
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
  let info = sysinfo.get_lines()


  io.print(ansi.clear_screen <> ansi.hide_cursor)
  exit_on_key(ansi.show_cursor)
  io.println("")

  animate(new_steam_row(), new_steam_row(), info)
}

fn animate(top_steam: String, bottom_steam: String, info: List(String)) -> Nil {
  let frame =
    list.zip(build_mug(top_steam, bottom_steam), info)
    |> list.map(fn(pair) {
      let #(left, right) = pair
      "  " <> left <> "   " <> right
    })
    |> string.join("\r\n")

  io.print(ansi.sync_start <> frame <> "\r\n" <> ansi.sync_end)

  sleep(animation_speed)

  io.print("\r" <> cursor_up(6))
  animate(bottom_steam, new_steam_row(), info)
}


@external(erlang, "timer", "sleep")
fn sleep(ms: Int) -> Nil

@external(erlang, "input_ffi", "exit_on_key")
fn exit_on_key(show_cursor: String) -> Nil
