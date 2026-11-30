import config
import gleam/list
import gleam/string
import gleeunit
import mug

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn mug_dimensions_test() {
  let lines = mug.build_mug("    #:#  ", "    :*   ")
  assert list.length(lines) == config.entries() |> list.length()
  assert list.all(lines, fn(line) { string.length(line) == 9 })
}

pub fn steam_row_length_test() {
  let row = mug.new_steam_row()
  assert string.length(row) == 9
}
