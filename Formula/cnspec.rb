
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.15.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "177fe38f07c018ce8ecb179effeda51613566fe2dc0d31e76580b901363da250"
    url "https://releases.mondoo.com/cnspec/14.15.0/cnspec_14.15.0_darwin_amd64.tar.gz"
  else
    sha256 "e274365bb2090d0756baa26bb75cfb2e3153446a1cc780adf0be11d918d2d02f"
    url "https://releases.mondoo.com/cnspec/14.15.0/cnspec_14.15.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

