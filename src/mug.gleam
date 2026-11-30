import config
import gleam/list
import gleam/string

pub fn new_steam_row() -> String {
  let steam =
    list.repeat(config.steam_chars, 3)
    |> list.filter_map(fn(pool) { list.first(list.sample(pool, 1)) })
    |> string.concat()

  "    " <> steam <> "  "
}

pub fn build_mug(top_steam: String, bottom_steam: String) -> List(String) {
  [
    top_steam,
    bottom_steam,
    "  _.---. ",
    "( |`---'|",
    " \\|     |",
    "  `*___*'",
  ]
}
