
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.16.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "e026cd5032051fc0c0332bee6fd6e0c0ed198b978607cf667bfbd5dc83aaa560"
    url "https://releases.mondoo.com/cnspec/14.16.0/cnspec_14.16.0_darwin_amd64.tar.gz"
  else
    sha256 "ea37394e7dc10bf5532685bbb4835c40f2eb1cd6abc63eb59b7452af9436efb0"
    url "https://releases.mondoo.com/cnspec/14.16.0/cnspec_14.16.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

