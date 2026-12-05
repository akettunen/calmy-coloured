import config
import gleam/list
import gleam/string
import gleam_community/ansi

pub fn new_steam_row() -> String {
  let steam =
    list.repeat(config.steam_chars, 3)
    |> list.filter_map(fn(pool) { list.first(list.sample(pool, 1)) })
    |> string.concat()

  "    " <> steam <> "  "
}

pub fn build_mug(
  top_steam: String,
  bottom_steam: String,
  height: Int,
) -> List(String) {
  let brown = 0x8b5a2b

  let steam =
    [top_steam, bottom_steam]
    |> list.map(ansi.white)

  let cup =
    [
      "  _.---. ",
      "( |`---'|",
      " \\|     |",
      "  `*___*'",
    ]
    |> list.map(fn(line) { line |> ansi.hex(brown) })

  pad_end(list.append(steam, cup), height, " " |> string.repeat(9))
}

fn pad_end(items: List(a), target_length: Int, pad_with: a) -> List(a) {
  let missing = target_length - list.length(items)

  case missing > 0 {
    True -> list.append(items, list.repeat(pad_with, times: missing))
    False -> items
  }
}
