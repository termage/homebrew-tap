# Rendered from grofe's packaging/homebrew/grofe.rb.tmpl by packaging/render.sh.
class Grofe < Formula
  desc "Terminal multiplexer for people who like tmux"
  homepage "https://termage.github.io/grofe/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/termage/grofe/releases/download/v0.8.0/grofe-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a2c709fac07aaed7713deeabf322f1e06f087e11d230446b07dcacc1121b6528"
    end
    on_intel do
      url "https://github.com/termage/grofe/releases/download/v0.8.0/grofe-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "fba625a0d1c19f00424bbd04b625f8664a94efb99d2e6274328d202dac685c7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/termage/grofe/releases/download/v0.8.0/grofe-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "46f3fc88c225eb67b35819ccd31e09a3ae55c2ca7a018dd8b91d6c350dd1a1a9"
    end
    on_intel do
      url "https://github.com/termage/grofe/releases/download/v0.8.0/grofe-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2bf2d26d94b3a537271bb025fd071706365777e4e686cc4a8cc579b2fe347bb"
    end
  end

  def install
    bin.install "grofe"
  end

  test do
    assert_match "grofe #{version}", shell_output("#{bin}/grofe -V")
  end
end
