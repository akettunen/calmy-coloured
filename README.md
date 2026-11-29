# ☕ calmy

*add a bit of coziness to your Linux*

A minimal, calm system fetch written in [Gleam](https://gleam.run/) with an animated steaming mug of tea.

![calmy preview](assets/preview.png)

## Features

- Procedural rising steam animation (flicker-free synchronized terminal output)
- Monochrome design that adapts to any terminal color scheme
- Minimal system info (`os`, `kernel`, `shell`, `uptime`) + a cozy message
- Press any key to exit cleanly

### Quick Install
Make sure you have [Gleam](https://gleam.rungetting-started/) and Erlang installed:

```sh
curl -L https://github.com/slntly/calmy/releases/latest/download/calmy -o ~/.local/bin/calmy
chmod +x ~/.local/bin/calmy
```

## Manual build & Install

Make sure you have [Gleam](https://gleam.rungetting-started/) and Erlang installed:

```sh
git clone https://github.com/slntly/calmy.git
cd calmy
gleam run -m gleescript
```

Move the generated executable to your `PATH`:

```sh
mv calmy ~/.local/bin/
```

## License

Made with ❤️ for everyone under the [MIT license](LICENSE).
