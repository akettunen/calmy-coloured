# ☕ calmy

*add a bit of coziness to your Linux*

A minimal, calm system fetch written in [Gleam](https://gleam.run/) with an animated steaming mug of tea.

![calmy preview](assets/preview.gif)

## Features

- Procedural rising steam animation (flicker-free synchronized terminal output)
- Monochrome design that adapts to any terminal color scheme
- Minimal system info (`os`, `kernel`, `shell`, `uptime`) + a cozy message
- Press any key to exit cleanly

## Quick Install

Download the standalone binary from the [Releases](https://github.com/slntly/calmy/releases/latest) page — no Erlang, Gleam, or Node/Bun runtime required:

```sh
curl -L https://github.com/slntly/calmy/releases/latest/download/calmy -o ~/.local/bin/calmy
chmod +x ~/.local/bin/calmy
```

## Manual build & Install

### Option 1: Standalone Binary (via Bun)

Requires [Gleam](https://gleam.run) and [Bun](https://bun.sh):

```sh
git clone https://github.com/slntly/calmy.git
cd calmy
gleam build --target javascript
bun build ./entry.mjs --compile --minify --outfile calmy
```

### Option 2: Erlang Escript

Requires [Gleam](https://gleam.run) and Erlang/OTP:

```sh
git clone https://github.com/slntly/calmy.git
cd calmy
gleam build
gleam run -m gleescript
```

## License

Made with ❤️ for everyone under the [MIT license](LICENSE).
