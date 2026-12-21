
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.23.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "8f46c5fe4a87602d2505654421051dacd8e0af656ec7253061bb27be0462f73e"
    url "https://releases.mondoo.com/cnspec/14.23.0/cnspec_14.23.0_darwin_amd64.tar.gz"
  else
    sha256 "5f22dbed151b1f6f9a76691c754b4acbc5141f746235fcb8baf56be8f8a6107b"
    url "https://releases.mondoo.com/cnspec/14.23.0/cnspec_14.23.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

