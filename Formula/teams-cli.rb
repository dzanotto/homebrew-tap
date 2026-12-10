class TeamsCli < Formula
  desc "Control Microsoft Teams calls through macOS Accessibility"
  homepage "https://github.com/dzanotto/teams-cli"

  license "MIT"

  bottle do
    root_url "https://github.com/dzanotto/homebrew-tap/releases/download/teams-cli-0.1.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "3f2a8805a09c43e31c731531eeea08b8beb23d7549a9935c0df580ad25e28972"
  end

  if Hardware::CPU.arm?
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.7/teams-cli-v0.1.7-macos-arm64.tar.gz"
    sha256 "a9833b401e18930e394b8989de9e209ade2d73c11ae19fec59f2877530b16c57"
  else
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.7/teams-cli-v0.1.7-macos-x86_64.tar.gz"
    sha256 "5acb2ff4c86ba01d6518d049f0db2e7b16ec10817a97c1c7311647203b13e74d"
  end

  depends_on macos: :ventura

  def install
    bin.install "teams-cli"
  end

  def caveats
    <<~EOS
      Teams CLI requires Accessibility permission for your terminal or launcher.

      Enable access in:
        System Settings → Privacy & Security → Accessibility

      If macOS requests permission for the executable itself, authorize:
        #{opt_bin}/teams-cli

      Microsoft Teams must be running for call controls to work.
    EOS
  end

  test do
    assert_match "teams-cli", shell_output("#{bin}/teams-cli --help")
  end
end
