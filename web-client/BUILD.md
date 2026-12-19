## How to build the web client

### Production

```sh
npm install
npm run tauri:build
```

### Development

```sh
npm install
npm run tauri:dev
```

### Dependencies for Debian 13
```sh
sudo apt-get install build-essential libgtk-3-dev
sudo apt-get install librust-soup3-sys-dev
sudo apt-get install webkit2gtk-4.1.pc
```

## Compile for Windows from Linux

### Install
```sh
apt install nsis
rustup target add x86_64-pc-windows-msvc
cargo install --locked cargo-xwin
```

### Compile

```sh
npm run tauri build -- --runner cargo-xwin --target x86_64-pc-windows-msvc
```