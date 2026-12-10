
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.20.1"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "35d7e343c2a7dcd8073569678af7b8089a7d526a8224dc3f0a5cf824c16b40db"
    url "https://releases.mondoo.com/cnspec/14.20.1/cnspec_14.20.1_darwin_amd64.tar.gz"
  else
    sha256 "e59812dc9331434c6f95ab2e2f7c66b86033e72bf72d0a5ca9f00ae80265006f"
    url "https://releases.mondoo.com/cnspec/14.20.1/cnspec_14.20.1_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

