import config
import gleam/option.{type Option, None, Some}
import gleam/string

/// What the command line asks the program to do.
pub type Command {
  Run(quote: Option(String))
  Help
  Version
}

/// An argument that could not be understood.
pub type Error {
  UnknownOption(String)
  MissingArgument(String)
}

const name = "calmy"

/// Arguments passed to the program, without the program itself.
@external(erlang, "ffi", "argv")
@external(javascript, "./ffi.mjs", "argv")
pub fn argv() -> List(String)

/// Parses command line arguments.
pub fn parse(argv: List(String)) -> Result(Command, Error) {
  parse_options(argv, Run(None))
}

fn parse_options(
  argv: List(String),
  command: Command,
) -> Result(Command, Error) {
  case argv {
    [] -> Ok(command)
    ["-h", ..] | ["--help", ..] -> Ok(Help)
    ["-v", ..rest] | ["--version", ..rest] -> parse_options(rest, Version)
    ["-q", quote, ..rest] | ["--quote", quote, ..rest] ->
      parse_options(rest, Run(Some(quote)))
    ["-q"] | ["--quote"] -> Error(MissingArgument("--quote"))
    [option, ..rest] ->
      case string.split_once(option, "--quote=") {
        Ok(#("", quote)) -> parse_options(rest, Run(Some(quote)))
        _ -> Error(UnknownOption(option))
      }
  }
}

/// Text printed for `--help`.
pub fn help_text() -> String {
  name
  <> " "
  <> config.version
  <> "\n\nUsage: "
  <> name
  <> " [OPTIONS]\n\nOptions:\n"
  <> "  -q, --quote <TEXT>  Set a custom cozy message\n"
  <> "  -h, --help          Print help\n"
  <> "  -v, --version       Print version"
}

/// Text printed for `--version`.
pub fn version_text() -> String {
  name <> " " <> config.version
}

/// Text printed when an option requires a value.
pub fn missing_argument_text(option: String) -> String {
  name
  <> ": option '"
  <> option
  <> "' requires an argument\nTry '"
  <> name
  <> " --help' for more information."
}

/// Text printed for an unknown option.
pub fn error_text(option: String) -> String {
  name
  <> ": unknown option '"
  <> option
  <> "'\nTry '"
  <> name
  <> " --help' for more information."
}
