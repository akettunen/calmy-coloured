# ☕ calmy

*add a bit of coziness to your Linux*
> Linux is the only officially supported system!
> 
> You can run calmy on Windows but its kinda tricky & its not officially supported...

A minimal, calm system fetch written in [Gleam](https://gleam.run/) with an animated steaming mug of tea & warm coffee like colors.

![calmy preview coloured](assets/calmyshowcase.gif)![calmy preview](assets/preview.gif)
> See all the previews here: [Assets](https://github.com/akettunen/calmy-coloured/tree/main/assets)!

## Features

+ Procedural rising steam animation (flicker-free synchronized terminal output)
+ Monochrome design that adapts to any terminal color scheme
+ Minimal system info (`os`, `kernel`, `shell`, `uptime`) + a randomly selected cozy message
+ Press any key to exit cleanly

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
mv ./calmy ~/.local/bin/calmy # (optional) Move the compiled binary into your PATH
```

### Option 2: Erlang Escript

Requires [Gleam](https://gleam.run) and Erlang/OTP:

```sh
git clone https://github.com/slntly/calmy.git
cd calmy
gleam build
gleam run -m gleescript
mv ./calmy ~/.local/bin/calmy # (optional) Move the compiled binary into your PATH
```

## Configuration

Following the suckless philosophy, `calmy` is configured directly in [`src/config.gleam`](src/config.gleam) before building. You can customize:
- `animation_speed` — frame delay in milliseconds
- `steam_chars` — character pool for procedural steam
- `quotes` — cozy MOTD lines
- `entries()` — system info lines displayed next to the mug

After editing [`src/config.gleam`](src/config.gleam), simply recompile using one of the build commands above.

## License

Made with ❤️ for everyone under the [MIT license](LICENSE).
