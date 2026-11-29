import gleam/list
import gleam/string
import gleeunit
import mug
import sysinfo

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn mug_dimensions_test() {
  let lines = mug.build_mug("    #:#  ", "    :*   ")
  assert list.length(lines) == 6
  assert list.all(lines, fn(line) { string.length(line) == 9 })
}

pub fn steam_row_length_test() {
  let row = mug.new_steam_row(["#", "*", " "])
  assert string.length(row) == 9
}

pub fn sysinfo_lines_count_test() {
  let lines = sysinfo.get_lines()
  assert list.length(lines) == 6
}
