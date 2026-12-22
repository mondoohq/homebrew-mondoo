
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.24.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "d6bb67342843549e25a90aedd29d674b62b91fbefd813a59900618e2a269887c"
    url "https://releases.mondoo.com/cnspec/14.24.0/cnspec_14.24.0_darwin_amd64.tar.gz"
  else
    sha256 "1f8793e5285bde7089e13cd4f062d50a8d7caf6fd60e4e32ab7ec8472fd2a142"
    url "https://releases.mondoo.com/cnspec/14.24.0/cnspec_14.24.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

