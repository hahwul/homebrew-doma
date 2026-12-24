# typed: strict
# frozen_string_literal: true

# This file is rendered by doma's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Doma < Formula
  desc "Directory tag manager - put your directories on the cutting board"
  homepage "https://github.com/hahwul/doma"
  version "0.7.0"
  license "MIT"

  # doma ships prebuilt binaries: Linux is statically linked (musl) and macOS
  # links only system libraries (system libsqlite3) plus statically linked
  # Crystal runtime libs, so the formula declares no dependencies. An otool
  # guard in release-binary.yml enforces that no Homebrew dylib leaks in.
  on_macos do
    on_arm do
      url "https://github.com/hahwul/doma/releases/download/v0.7.0/doma-v0.7.0-osx-arm64"
      sha256 "0687039cb64640dec236efd976f5732519b071782680b5342c4aae6af4c08a99"
    end
    on_intel do
      url "https://github.com/hahwul/doma/releases/download/v0.7.0/doma-v0.7.0-osx-x86_64"
      sha256 "3041648507640494833002f09ddc2bde5b97839e6485a0a77e790994619c646d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hahwul/doma/releases/download/v0.7.0/doma-v0.7.0-linux-arm64"
      sha256 "4e68ef5d63121890732fd572c8dccd5e41050bb5d9c3dc78f6a4b42c1d383dbf"
    end
    on_intel do
      url "https://github.com/hahwul/doma/releases/download/v0.7.0/doma-v0.7.0-linux-x86_64"
      sha256 "bcd4c6b36ee71ee4cbaf6e22393f33db6216d549d39e2c4891cecb232ef57af6"
    end
  end

  def install
    bin.install Dir["doma-v0.7.0-*"].first => "doma"
  end

  test do
    system "#{bin}/doma", "version"
  end
end
