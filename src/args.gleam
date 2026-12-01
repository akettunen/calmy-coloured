import config

/// What the command line asks the program to do.
pub type Command {
  Run
  Help
  Version
}

/// An argument that could not be understood.
pub type Error {
  UnknownOption(String)
}

const name = "calmy"

/// Arguments passed to the program, without the program itself.
@external(erlang, "ffi", "argv")
@external(javascript, "./ffi.mjs", "argv")
pub fn argv() -> List(String)

/// Parses command line arguments.
pub fn parse(argv: List(String)) -> Result(Command, Error) {
  parse_options(argv, Run)
}

fn parse_options(
  argv: List(String),
  command: Command,
) -> Result(Command, Error) {
  case argv {
    [] -> Ok(command)
    [option, ..rest] ->
      case option {
        "-h" | "--help" -> Ok(Help)
        "-v" | "--version" -> parse_options(rest, Version)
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
  <> "  -h, --help     Print help\n"
  <> "  -v, --version  Print version"
}

/// Text printed for `--version`.
pub fn version_text() -> String {
  name <> " " <> config.version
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
