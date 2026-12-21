class Ork < Formula
  desc "Ephemeral environment orchestration for preview, test, and development sandboxes"
  homepage "https://tryork.dev"
  version "0.1.0-dev.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/orkhq/ork/releases/download/v0.1.0-dev.5/ork_v0.1.0-dev.5_Darwin_arm64.tar.gz"
      sha256 "d519914e5c00df83eee56f8872e64de2d38a2e2cd0e84f3f47dcf5fc4ab1d3c7"
    else
      url "https://github.com/orkhq/ork/releases/download/v0.1.0-dev.5/ork_v0.1.0-dev.5_Darwin_x86_64.tar.gz"
      sha256 "8cf2758955e4ead1fe432cbb738175cbeb93e7dc5c93d756ddd5268d935762d9"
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
