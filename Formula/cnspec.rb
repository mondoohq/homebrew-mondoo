
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.17.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "522d4e4f5686e26d95e70bf72199e86b1ed22803b7135c621e480790d55a0a54"
    url "https://releases.mondoo.com/cnspec/14.17.0/cnspec_14.17.0_darwin_amd64.tar.gz"
  else
    sha256 "7b6557f2bf319fc2cc8a57f8158bfe93ec1b58980a2f6d72c8103604c50c6a0f"
    url "https://releases.mondoo.com/cnspec/14.17.0/cnspec_14.17.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

