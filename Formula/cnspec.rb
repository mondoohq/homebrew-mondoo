
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.24.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "d6bb67342843549e25a90aedd29d674b62b91fbefd813a59900618e2a269887c"
    url "https://releases.mondoo.com/cnspec/14.24.0/cnspec_14.24.0_darwin_amd64.tar.gz"
  else
    sha256 "1f8793e5285bde7089e13cd4f062d50a8d7caf6fd60e4e32ab7ec8472fd2a142"
    url "https://releases.mondoo.com/cnspec/14.24.0/cnspec_14.24.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

