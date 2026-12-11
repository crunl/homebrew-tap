cask "font-openmono-nerd-font" do
  version "1.002"
  sha256 "77ecbe3fa29248543b679f8a9dbb16707074343dfe06fb42bd233fb5d11549ea"

  url "https://github.com/anomalyco/openmono/releases/download/v#{version}/OpenMonoNerd-#{version}.zip"
  name "OpenMono Nerd"
  desc "Monospace family with Nerd Font icons for terminals"
  homepage "https://openmono.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  font "OpenMonoNerd-#{version}/ttf/OpenMonoNerd-Bold.ttf"
  font "OpenMonoNerd-#{version}/ttf/OpenMonoNerd-BoldItalic.ttf"
  font "OpenMonoNerd-#{version}/ttf/OpenMonoNerd-Italic.ttf"
  font "OpenMonoNerd-#{version}/ttf/OpenMonoNerd-Regular.ttf"

  zap :not_required
end
