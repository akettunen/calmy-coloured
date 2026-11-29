import ansi
import gleam/io
import gleam/list
import gleam/string
import mug
import sysinfo

/// Time taken for a frame to change (ms)
const animation_speed = 350

/// Characters used for steam generation
const steam_chars = ["#", "*", ":", "°", "·", ".", " ", " ", " "]

fn next_steam() -> String {
  mug.new_steam_row(steam_chars)
}

pub fn main() {
  io.print(ansi.clear_screen <> ansi.hide_cursor <> "\r\n")
  exit_on_key(ansi.show_cursor)

  animate(next_steam(), next_steam(), sysinfo.get_lines())
}

fn animate(top_steam: String, bottom_steam: String, info: List(String)) -> Nil {
  let frame =
    list.map2(mug.build_mug(top_steam, bottom_steam), info, fn(left, right) {
      "  " <> left <> "   " <> right
    })
    |> string.join("\r\n")

  io.print(ansi.sync_start <> frame <> "\r\n" <> ansi.sync_end)

  sleep(animation_speed)

  io.print("\r" <> ansi.cursor_up(6))
  animate(bottom_steam, next_steam(), info)
}

@external(erlang, "timer", "sleep")
fn sleep(ms: Int) -> Nil

@external(erlang, "input_ffi", "exit_on_key")
fn exit_on_key(show_cursor: String) -> Nil
