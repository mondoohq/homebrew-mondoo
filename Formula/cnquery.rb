
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.17.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "522d4e4f5686e26d95e70bf72199e86b1ed22803b7135c621e480790d55a0a54"
    url "https://releases.mondoo.com/cnspec/14.17.0/cnspec_14.17.0_darwin_amd64.tar.gz"
  else
    sha256 "7b6557f2bf319fc2cc8a57f8158bfe93ec1b58980a2f6d72c8103604c50c6a0f"
    url "https://releases.mondoo.com/cnspec/14.17.0/cnspec_14.17.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

