import gleam/io
import gleam/list
import gleam/string

import ansi
import sysinfo
import mug

/// Time taken for a frame to change (ms)
const animation_speed = 350
/// Characters used for steam generation
const steam_chars = ["#", "#", "*", ":", " ", " "]

pub fn main() {
  let info = sysinfo.get_lines()

  io.print(ansi.clear_screen <> ansi.hide_cursor)
  exit_on_key(ansi.show_cursor)
  io.println("")

  animate(mug.new_steam_row(steam_chars), mug.new_steam_row(steam_chars), info)
}

fn animate(top_steam: String, bottom_steam: String, info: List(String)) -> Nil {
  let frame =
    list.zip(mug.build_mug(top_steam, bottom_steam), info)
    |> list.map(fn(pair) {
      let #(left, right) = pair
      "  " <> left <> "   " <> right
    })
    |> string.join("\r\n")

  io.print(ansi.sync_start <> frame <> "\r\n" <> ansi.sync_end)

  sleep(animation_speed)

  io.print("\r" <> ansi.cursor_up(6))
  animate(bottom_steam, mug.new_steam_row(steam_chars), info)
}


@external(erlang, "timer", "sleep")
fn sleep(ms: Int) -> Nil

@external(erlang, "input_ffi", "exit_on_key")
fn exit_on_key(show_cursor: String) -> Nil
