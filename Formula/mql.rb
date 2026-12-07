
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.18.0"
  

  if Hardware::CPU.intel?
    sha256 "9f76214b404a883c888e109fa6ad35ce1a471221addc8d00a1159ef0b38df189"
    url "https://releases.mondoo.com/mql/14.18.0/mql_14.18.0_darwin_amd64.tar.gz"
  else
    sha256 "b22d00ead4b3ff518b9af613c633a8441ea868172cf28c2dbe3f6b4db508255a"
    url "https://releases.mondoo.com/mql/14.18.0/mql_14.18.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

