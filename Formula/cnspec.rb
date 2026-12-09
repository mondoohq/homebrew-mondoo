
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.20.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "aa77fd505675dd354128bafd9b36f38968882a3db51828a723062428fece0637"
    url "https://releases.mondoo.com/cnspec/14.20.0/cnspec_14.20.0_darwin_amd64.tar.gz"
  else
    sha256 "5c1ebff4fe1f9024662bd57496bb8bcd07ed1a6a2d3ca1848012f2b05cc3ab6c"
    url "https://releases.mondoo.com/cnspec/14.20.0/cnspec_14.20.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

