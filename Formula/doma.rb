# typed: strict
# frozen_string_literal: true

# This file is rendered by doma's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Doma < Formula
  desc "Directory tag manager - put your directories on the cutting board"
  homepage "https://github.com/hahwul/doma"
  version "0.6.1"
  license "MIT"

  # doma ships prebuilt binaries: Linux is statically linked (musl) and macOS
  # links only system libraries (system libsqlite3) plus statically linked
  # Crystal runtime libs, so the formula declares no dependencies. An otool
  # guard in release-binary.yml enforces that no Homebrew dylib leaks in.
  on_macos do
    on_arm do
      url "https://github.com/hahwul/doma/releases/download/v0.6.1/doma-v0.6.1-osx-arm64"
      sha256 "db1eb36b9870ada8658010ce2eff6ff4eda4b39b4ab14f68281121333a708942"
    end
    on_intel do
      url "https://github.com/hahwul/doma/releases/download/v0.6.1/doma-v0.6.1-osx-x86_64"
      sha256 "6a7a2d1299e244fc4c76037572250f3cfdf9201b9bd0cc6aadd0496f9a9cbf6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hahwul/doma/releases/download/v0.6.1/doma-v0.6.1-linux-arm64"
      sha256 "ebb47a4376ca408a1c768be5e9f63b61447e5a754adb5c87e48bc7e194046956"
    end
    on_intel do
      url "https://github.com/hahwul/doma/releases/download/v0.6.1/doma-v0.6.1-linux-x86_64"
      sha256 "ac905133297f0b02b79b5a95c0084103239027893b1fbdb9efa3ae7aa45600df"
    end
  end

  def install
    bin.install Dir["doma-v0.6.1-*"].first => "doma"
  end

  test do
    system "#{bin}/doma", "version"
  end
end
