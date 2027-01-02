
# Copyright Mondoo, Inc. 2027
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.25.0"
  

  if Hardware::CPU.intel?
    sha256 "3b743719046d55be6394a55d6dcffd69e103efa112f329e2a0706839e83e30b5"
    url "https://releases.mondoo.com/mql/14.25.0/mql_14.25.0_darwin_amd64.tar.gz"
  else
    sha256 "fc2b7b1af004f5843f4c5418b98ad09e16777adb4d51a1edd6ce080a443cf0c9"
    url "https://releases.mondoo.com/mql/14.25.0/mql_14.25.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

