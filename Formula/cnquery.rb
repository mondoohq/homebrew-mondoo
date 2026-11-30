
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.15.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "177fe38f07c018ce8ecb179effeda51613566fe2dc0d31e76580b901363da250"
    url "https://releases.mondoo.com/cnspec/14.15.0/cnspec_14.15.0_darwin_amd64.tar.gz"
  else
    sha256 "e274365bb2090d0756baa26bb75cfb2e3153446a1cc780adf0be11d918d2d02f"
    url "https://releases.mondoo.com/cnspec/14.15.0/cnspec_14.15.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

