
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.20.1"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "35d7e343c2a7dcd8073569678af7b8089a7d526a8224dc3f0a5cf824c16b40db"
    url "https://releases.mondoo.com/cnspec/14.20.1/cnspec_14.20.1_darwin_amd64.tar.gz"
  else
    sha256 "e59812dc9331434c6f95ab2e2f7c66b86033e72bf72d0a5ca9f00ae80265006f"
    url "https://releases.mondoo.com/cnspec/14.20.1/cnspec_14.20.1_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

