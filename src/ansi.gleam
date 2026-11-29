import gleam/int

pub const esc = "\u{001b}"

pub const clear_screen = esc <> "[2J" <> esc <> "[H"

pub const show_cursor = esc <> "[?25h"

pub const hide_cursor = esc <> "[?25l"

pub const sync_start = esc <> "[?2026h"

pub const sync_end = esc <> "[?2026l"

pub fn cursor_up(lines: Int) -> String {
  esc <> "[" <> int.to_string(lines) <> "A"
}
