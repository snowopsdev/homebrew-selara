# Selara for Homebrew

Install [Selara](https://github.com/snowopsdev/selara) on an Apple silicon Mac running macOS 11 or later.

## Menu bar app

```sh
brew tap snowopsdev/selara
brew trust --cask snowopsdev/selara/selara
brew install --cask snowopsdev/selara/selara
```

Open Selara from Applications and follow the setup steps. To work with selected text, allow Selara under **System Settings → Privacy & Security → Accessibility**.

## Command-line tool

The CLI is optional. The app includes its own copy.

```sh
brew tap snowopsdev/selara
brew trust --formula snowopsdev/selara/selara
brew install --formula snowopsdev/selara/selara
selara --version
```

If your version of Homebrew predates `brew trust`, skip that command.

## Updates

Run `brew update`, then use the command for the package you installed.

```sh
brew upgrade --cask snowopsdev/selara/selara
brew upgrade --formula snowopsdev/selara/selara
```

The [Selara release workflow](https://github.com/snowopsdev/selara/actions/workflows/desktop-release.yml) publishes the cask and formula after it verifies the [latest stable release](https://github.com/snowopsdev/selara/releases/latest). Report installation problems in [Selara issues](https://github.com/snowopsdev/selara/issues).
