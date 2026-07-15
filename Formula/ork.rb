class Ork < Formula
  desc "Ephemeral environment orchestration for preview, test, and development sandboxes"
  homepage "https://tryork.dev"
  version "0.1.0-dev.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orkhq/ork/releases/download/v0.1.0-dev.4/ork_v0.1.0-dev.4_Darwin_arm64.tar.gz"
      sha256 "36554482e804a3b05dddd63fd95e2a78b96bc79feb88079cd960e236e1a88b7f"
    else
      url "https://github.com/orkhq/ork/releases/download/v0.1.0-dev.4/ork_v0.1.0-dev.4_Darwin_x86_64.tar.gz"
      sha256 "88dfb3a8a2e4925621aa9756d69e2c7af57ea05205b701af1a34499930c053fb"
    end
  end

  def install
    executable = Dir["ork_*/ork"].first || "ork"
    bin.install executable => "ork"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ork version")
  end
end
