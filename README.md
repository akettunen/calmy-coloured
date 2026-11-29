# ☕ calmy

*add a bit of coziness to your Linux*

A minimal, calm system fetch written in [Gleam](https://gleam.run/) with an animated steaming mug of tea.

![calmy preview](assets/preview.gif)

## Features

- Procedural rising steam animation (flicker-free synchronized terminal output)
- Monochrome design that adapts to any terminal color scheme
- Minimal system info (`os`, `kernel`, `shell`, `uptime`) + a cozy message
- Press any key to exit cleanly

### Quick Install

Make sure you have **Erlang** installed:

<details>
<summary>How to install Erlang on popular distros</summary>

- **Arch Linux:**
  ```sh
  sudo pacman -S erlang-headless
  ```
- **Debian / Ubuntu:**
  ```sh
  sudo apt install erlang-nox
  ```
- **Fedora:**
  ```sh
  sudo dnf install erlang
  ```
- **openSUSE:**
  ```sh
  sudo zypper install erlang
  ```
- **Alpine Linux:**
  ```sh
  sudo apk add erlang
  ```
- **Void Linux:**
  ```sh
  sudo xbps-install -S erlang
  ```

</details>

Then download the latest release binary:

```sh
curl -L https://github.com/slntly/calmy/releases/latest/download/calmy -o ~/.local/bin/calmy
chmod +x ~/.local/bin/calmy
```

## Manual build & Install

Make sure you have both [Gleam](https://gleam.run) and **Erlang** installed, then clone and build:

```sh
git clone https://github.com/slntly/calmy.git
cd calmy
gleam build 
gleam run -m gleescript
mv calmy ~/.local/bin/
```

## License

Made with ❤️ for everyone under the [MIT license](LICENSE).
