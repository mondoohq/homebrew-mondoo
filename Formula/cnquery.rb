
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.18.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "7d17a32da3982305463392b0ce21d14ac575eba27854513776818ff5a6b3e410"
    url "https://releases.mondoo.com/cnspec/14.18.0/cnspec_14.18.0_darwin_amd64.tar.gz"
  else
    sha256 "4a75c08555f3257d4738c7097f98fb729a3c0ce9b77a82247cb68470d3d6ce23"
    url "https://releases.mondoo.com/cnspec/14.18.0/cnspec_14.18.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

