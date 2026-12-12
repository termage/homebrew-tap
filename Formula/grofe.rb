# Rendered from grofe's packaging/homebrew/grofe.rb.tmpl by packaging/render.sh.
class Grofe < Formula
  desc "Terminal multiplexer for people who like tmux"
  homepage "https://termage.github.io/grofe/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/termage/grofe/releases/download/v0.8.1/grofe-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "ae4ff436756b34b30662a4adb72e01bb29f8edc1da3818c9ddf4843691e9c23c"
    end
    on_intel do
      url "https://github.com/termage/grofe/releases/download/v0.8.1/grofe-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "71f5e81d871d56dd313b5a3966ffa76ba2a1ad4707218480321f4efa242a4330"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/termage/grofe/releases/download/v0.8.1/grofe-v0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b174161d453e3c06fdfcc053022f7725d3a95945b70025fb1e20a7c16510c49"
    end
    on_intel do
      url "https://github.com/termage/grofe/releases/download/v0.8.1/grofe-v0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8da60ab5bc6cc4750fb039abc5f5497cd6a9695aef4099c8f54f35c723b51472"
    end
  end

  def install
    bin.install "grofe"
  end

  test do
    assert_match "grofe #{version}", shell_output("#{bin}/grofe -V")
  end
end
