import config
import envoy
import gleam/float
import gleam/int
import gleam/list
import gleam/result
import gleam/string
import simplifile

pub fn get_lines() -> List(String) {
  [
    "os      " <> os(),
    "kernel  " <> kernel(),
    "shell   " <> shell(),
    "uptime  " <> uptime(),
    "",
    motd(),
  ]
}

fn motd() -> String {
  let idx = int.random(list.length(config.quotes))
  case list.drop(config.quotes, idx) {
    [first, ..] -> first
    [] -> "stay calm..."
  }
}

fn os() -> String {
  simplifile.read("/etc/os-release")
  |> result.unwrap("")
  |> string.split("\n")
  |> list.find(fn(line) { string.starts_with(line, "PRETTY_NAME=") })
  |> result.unwrap("PRETTY_NAME=\"Linux\"")
  |> string.replace("PRETTY_NAME=", "")
  |> string.replace("\"", "")
}

fn kernel() -> String {
  simplifile.read("/proc/sys/kernel/osrelease")
  |> result.unwrap("unknown")
  |> string.trim()
  |> string.split("-")
  |> list.first()
  |> result.unwrap("unknown")
}

fn shell() -> String {
  envoy.get("SHELL")
  |> result.unwrap("/bin/sh")
  |> string.split("/")
  |> list.last()
  |> result.unwrap("sh")
}

fn uptime() -> String {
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

  int.to_string(days)
  <> "d "
  <> int.to_string(hours)
  <> "h "
  <> int.to_string(mins)
  <> "m"
}
