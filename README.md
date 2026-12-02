# kearril Homebrew Tap

Homebrew formulae for tools by [kearril](https://github.com/kearril), plus CLI builds of tools used on my machines.

| Formula | What | Updates |
| :--- | :--- | :--- |
| `tacit` | [TacitMemory](https://github.com/kearril/tacit-memory) | pushed by its release workflow |
| `easytier` | [EasyTier](https://github.com/EasyTier/EasyTier) CLI (`easytier-core`, `easytier-cli`), macOS | daily `bump-easytier` workflow, stable releases only |

## Usage

```bash
brew install kearril/tap/tacit
```

Or tap first:

```bash
brew tap kearril/tap
brew install tacit
```

EasyTier runs as a root service (it creates a TUN device) and reads `$(brew --prefix)/etc/easytier/config.toml`:

```bash
brew install kearril/tap/easytier
sudo brew services start easytier
```
