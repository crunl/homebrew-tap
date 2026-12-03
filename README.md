# crunl/homebrew-tap

Homebrew tap for apps not available in homebrew-core.

## Usage

```bash
brew tap crunl/tap
```

## Casks

| Name | Description | Install |
| ---- | ----------- | ------- |
| [OpenMono](Casks/font-openmono.rb) | Monospace family for code and terminals | `brew install --cask crunl/tap/font-openmono` |
| [OpenMono Nerd](Casks/font-openmono-nerd-font.rb) | OpenMono with Nerd Font icons for terminals | `brew install --cask crunl/tap/font-openmono-nerd-font` |
| [OpenMono Kinky](Casks/font-openmono-kinky.rb) | OpenMono with alternate letter shapes | `brew install --cask crunl/tap/font-openmono-kinky` |

> These casks are a temporary bridge until OpenMono ships official Homebrew casks.
> Once available, switch with:
>
> ```bash
> brew untap crunl/tap
> brew install --cask font-openmono font-openmono-nerd-font font-openmono-kinky
> ```
