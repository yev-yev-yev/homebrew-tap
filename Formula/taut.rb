class Taut < Formula
  desc "Changes the speed of audio, not its pitch"
  homepage "https://github.com/yev-yev-yev/taut-audio"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yev-yev-yev/taut-audio/releases/download/v0.1.0/taut-aarch64-apple-darwin.tar.gz"
      sha256 "ede6e9c44d379b811d740ccfc8832b6559eb7880a4c521f4ad6fe3adf84960e0"
    end
    on_intel do
      url "https://github.com/yev-yev-yev/taut-audio/releases/download/v0.1.0/taut-x86_64-apple-darwin.tar.gz"
      sha256 "9e45ddf5d1cb869ce21bd08ffd5fcab4c0c1430327f64d0769f4ded87c535453"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yev-yev-yev/taut-audio/releases/download/v0.1.0/taut-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7e5712ba61936ab23d435cdc7586fe32f773c325a4dc27f8f3a0808dbfff165"
    end
    on_intel do
      url "https://github.com/yev-yev-yev/taut-audio/releases/download/v0.1.0/taut-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d646bbb63a094095d145f456beee62028bdf532087a5e072689257642d76da63"
    end
  end

  def install
    bin.install "taut"
    pkgshare.install "SKILL.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taut --version")
  end
end
