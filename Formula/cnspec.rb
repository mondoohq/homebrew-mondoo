
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.16.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "e026cd5032051fc0c0332bee6fd6e0c0ed198b978607cf667bfbd5dc83aaa560"
    url "https://releases.mondoo.com/cnspec/14.16.0/cnspec_14.16.0_darwin_amd64.tar.gz"
  else
    sha256 "ea37394e7dc10bf5532685bbb4835c40f2eb1cd6abc63eb59b7452af9436efb0"
    url "https://releases.mondoo.com/cnspec/14.16.0/cnspec_14.16.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

