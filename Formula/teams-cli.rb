class TeamsCli < Formula
  desc "Control Microsoft Teams calls through macOS Accessibility"
  homepage "https://github.com/dzanotto/teams-cli"

  license "MIT"

  bottle do
    root_url "https://github.com/dzanotto/homebrew-tap/releases/download/teams-cli-0.1.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "acea3446b7dc60a64f7bf33e818a61cb3d6a2afad357332c65882bdf9a6756c4"
  end

  if Hardware::CPU.arm?
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.6/teams-cli-v0.1.6-macos-arm64.tar.gz"
    sha256 "3daf16c1bead5d84d69f36a80d13aafba176b53690d2805a3d2687bb432e3dff"
  else
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.6/teams-cli-v0.1.6-macos-x86_64.tar.gz"
    sha256 "cdf49e811e916a1374b413acea07b9d6f0178eb65d5d33dd88924dba3e5a8f4e"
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
