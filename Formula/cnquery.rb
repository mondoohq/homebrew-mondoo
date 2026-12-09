
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.20.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "aa77fd505675dd354128bafd9b36f38968882a3db51828a723062428fece0637"
    url "https://releases.mondoo.com/cnspec/14.20.0/cnspec_14.20.0_darwin_amd64.tar.gz"
  else
    sha256 "5c1ebff4fe1f9024662bd57496bb8bcd07ed1a6a2d3ca1848012f2b05cc3ab6c"
    url "https://releases.mondoo.com/cnspec/14.20.0/cnspec_14.20.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

