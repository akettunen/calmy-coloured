import ansi
import args
import config
import gleam/io
import gleam/list
import gleam/option.{type Option}
import gleam/string
import mug
import sysinfo

pub fn main() {
  case args.parse(args.argv()) {
    Ok(args.Run(quote)) -> run(quote)
    Ok(args.Help) -> io.println(args.help_text())
    Ok(args.Version) -> io.println(args.version_text())
    Error(args.MissingArgument(option)) ->
      io.println_error(args.missing_argument_text(option))
    Error(args.UnknownOption(option)) ->
      io.println_error(args.error_text(option))
  }
}

fn run(custom_quote: Option(String)) {
  io.print(ansi.clear_screen <> ansi.hide_cursor <> "\r\n")
  exit_on_key(ansi.show_cursor)

  let quote =
    option.lazy_unwrap(custom_quote, fn() { sysinfo.motd(config.quotes) })
  let height = config.entries(quote) |> list.length()

  animate(mug.new_steam_row(), mug.new_steam_row(), quote, height)
}

fn animate(
  top_steam: String,
  bottom_steam: String,
  quote: String,
  height: Int,
) -> Nil {
  let info = config.entries(quote)
  let frame =
    list.map2(
      mug.build_mug(top_steam, bottom_steam, height),
      info,
      fn(left, right) { "  " <> left <> "   " <> right },
    )
    |> string.join("\r\n")

  io.print(ansi.sync_start <> frame <> "\r\n" <> ansi.sync_end)

  use <- after(config.animation_speed)

  io.print("\r" <> ansi.cursor_up(height))
  animate(bottom_steam, mug.new_steam_row(), quote, height)
}

@external(erlang, "ffi", "after")
@external(javascript, "./ffi.mjs", "after")
fn after(ms: Int, callback: fn() -> a) -> Nil

@external(erlang, "ffi", "exit_on_key")
@external(javascript, "./ffi.mjs", "exit_on_key")
fn exit_on_key(show_cursor: String) -> Nil
