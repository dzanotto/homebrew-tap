class TeamsCli < Formula
  desc "Control Microsoft Teams calls through macOS Accessibility"
  homepage "https://github.com/dzanotto/teams-cli"

  license "MIT"

  bottle do
    root_url "https://github.com/dzanotto/homebrew-tap/releases/download/teams-cli-0.1.8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "331b7f5793f14f3d5edd23200de51d6b6addf2c9c974a1db868a6e01f4d40481"
  end

  if Hardware::CPU.arm?
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.8/teams-cli-v0.1.8-macos-arm64.tar.gz"
    sha256 "b27ea360e795c18bc637f29d47a83e7d2819a5f02975e991a1f2e2c7d42cc105"
  else
    url "https://github.com/dzanotto/teams-cli/releases/download/v0.1.8/teams-cli-v0.1.8-macos-x86_64.tar.gz"
    sha256 "a2d79612aaad1465f1f4792e5ef86c44877c4e74b582c07dbf0d558a4c7bea1b"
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
