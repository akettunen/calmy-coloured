import gleam/int
import gleam/list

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

pub fn new_steam_row(chars: List(String)) -> String {
  "    " <> generate_steam_row(3, chars) <> "  "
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
