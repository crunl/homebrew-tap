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
| [Douyin Streaming Tool](Casks/douyin-streamingtool.rb) | Douyin live streaming tool (抖音直播伴侣) | `brew install --cask crunl/tap/douyin-streamingtool` |

> The OpenMono casks are a temporary bridge until OpenMono ships official Homebrew casks.
> Once available, switch with:
>
> ```bash
> brew untap crunl/tap
> brew install --cask font-openmono font-openmono-nerd-font font-openmono-kinky
> ```

## Maintenance

Cask versions are checked every 3 hours by the [`Bump casks`](.github/workflows/bump.yml) workflow. It runs `brew livecheck` on each cask's `livecheck` block and commits version bumps to `main` automatically. The [`Audit`](.github/workflows/audit.yml) workflow runs `brew style` on every push and pull request touching `Casks/`.

For Douyin Streaming Tool, the vendor download URL is unversioned and changes with each release, so the cask uses `sha256 :no_check`; version detection uses the vendor's own update-check API instead.
