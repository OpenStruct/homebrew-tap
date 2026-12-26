# Homebrew Tap — OpenStruct

Custom Homebrew formulae by [OpenStruct](https://github.com/OpenStruct).

## Install

```bash
brew tap openstruct/tap
brew install dx-tools
brew install mac-disk-cleaner
brew install crosspresent
brew trust --cask openstruct/tap/zipexplorer
brew install --cask zipexplorer
brew trust --cask openstruct/tap/mac-disk-cleaner-app
brew install --cask mac-disk-cleaner-app
```

## Available Formulae

| Formula | Description |
|---------|-------------|
| `dx-tools` | 23 developer tools in one CLI — JSON, JWT, ports, hashing, base64, UUID & more |
| `mac-disk-cleaner` | Find and safely delete what's filling your Mac's disk — caches, Xcode, node_modules, Docker |
| `crosspresent` | Turn one Markdown file into a self-contained HTML presentation |

## Available Casks

| Cask | Description |
|------|-------------|
| `zipexplorer` | Mac app: open password-protected zips (AES), 7z, RAR and tar.gz; create encrypted zips |
| `mac-disk-cleaner-app` | Mac Disk Cleaner as a Mac app with its own window (the formula is the command-line version) |

## Usage

```bash
dx --help
dx json format '{"a":1}'
dx port list
dx hash "hello"
dx uuid
```

## Links

- [DX Tools Website](https://openstruct.github.io/dx-tools/)
- [DX Tools Repo](https://github.com/OpenStruct/dx-tools)
- [Mac Disk Cleaner Website](https://openstruct.github.io/mac-disk-cleaner/)
- [Mac Disk Cleaner Repo](https://github.com/OpenStruct/mac-disk-cleaner)
- [crossPresent Repo](https://github.com/OpenStruct/crosspresent)
- [zipExplorer Website](https://openstruct.github.io/zipExplorer/)
- [zipExplorer Repo](https://github.com/OpenStruct/zipExplorer)
