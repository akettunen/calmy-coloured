import envoy
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn motd(quotes: List(String)) -> String {
  let idx = int.random(list.length(quotes))
  case list.drop(quotes, idx) {
    [first, ..] -> first
    [] -> "stay calm..."
  }
}

pub fn user() -> String {
  envoy.get("USER")
  |> result.unwrap("user")
  |> string.trim()
}

pub fn hostname() -> String {
  simplifile.read("/etc/hostname")
  |> result.unwrap("hostname")
  |> string.trim()
}

pub fn os() -> String {
  simplifile.read("/etc/os-release")
  |> result.unwrap("")
  |> string.split("\n")
  |> list.find(fn(line) { string.starts_with(line, "PRETTY_NAME=") })
  |> result.unwrap("PRETTY_NAME=\"unknown\"")
  |> string.replace("PRETTY_NAME=", "")
  |> string.replace("\"", "")
}

pub fn kernel() -> String {
  simplifile.read("/proc/sys/kernel/osrelease")
  |> result.unwrap("unknown")
  |> string.trim()
  |> string.split("-")
  |> list.first()
  |> result.unwrap("unknown")
}

pub fn shell() -> String {
  envoy.get("SHELL")
  |> result.unwrap("/bin/sh")
  |> string.split("/")
  |> list.last()
  |> result.unwrap("sh")
}

pub fn de_wm() -> String {
  let raw =
    envoy.get("XDG_CURRENT_DESKTOP")
    |> result.lazy_or(fn() { envoy.get("DESKTOP_SESSION") })
    |> result.unwrap("TTY")

  raw
  |> string.split(":")
  |> list.last
  |> result.unwrap(raw)
}

pub fn uptime() -> String {
  let secs =
    simplifile.read("/proc/uptime")
    |> result.unwrap("0")
    |> string.split(" ")
    |> list.first()
    |> result.unwrap("0")
    |> float.parse()
    |> result.unwrap(0.0)

  let total_mins = float.round(secs) / 60
  let days = total_mins / 1440
  let hours = { total_mins % 1440 } / 60
  let mins = total_mins % 60

  let parts =
    [
      case days > 0 {
        True -> Ok(int.to_string(days) <> "d")
        False -> Error(Nil)
      },
      case hours > 0 {
        True -> Ok(int.to_string(hours) <> "h")
        False -> Error(Nil)
      },
      Ok(int.to_string(mins) <> "m"),
    ]
    |> result.values()

  string.join(parts, " ")
}
