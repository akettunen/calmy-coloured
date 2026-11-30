import ansi
import config
import gleam/io
import gleam/list
import gleam/string
import mug

pub fn main() {
  io.print(ansi.clear_screen <> ansi.hide_cursor <> "\r\n")
  exit_on_key(ansi.show_cursor)

  animate(mug.new_steam_row(), mug.new_steam_row(), config.entries())
}

fn animate(top_steam: String, bottom_steam: String, info: List(String)) -> Nil {
  let frame =
    list.map2(mug.build_mug(top_steam, bottom_steam), info, fn(left, right) {
      "  " <> left <> "   " <> right
    })
    |> string.join("\r\n")

  io.print(ansi.sync_start <> frame <> "\r\n" <> ansi.sync_end)

  use <- after(config.animation_speed)

  io.print("\r" <> ansi.cursor_up(config.entries() |> list.length()))
  animate(bottom_steam, mug.new_steam_row(), info)
}

@external(erlang, "ffi", "after")
@external(javascript, "./ffi.mjs", "after")
fn after(ms: Int, callback: fn() -> a) -> Nil

@external(erlang, "ffi", "exit_on_key")
@external(javascript, "./ffi.mjs", "exit_on_key")
fn exit_on_key(show_cursor: String) -> Nil
