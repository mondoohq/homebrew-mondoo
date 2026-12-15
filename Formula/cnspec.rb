
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.22.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "efe32829184ea7007f041f74f679b29ce786889d0b28cca124ce3a5226625845"
    url "https://releases.mondoo.com/cnspec/14.22.0/cnspec_14.22.0_darwin_amd64.tar.gz"
  else
    sha256 "8549979e9ce053dfd35f77ff6843ca75b63fb4ff00f6df74f9e106c1c5769dc0"
    url "https://releases.mondoo.com/cnspec/14.22.0/cnspec_14.22.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

