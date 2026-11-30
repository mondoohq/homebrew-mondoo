
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.15.0"
  

  if Hardware::CPU.intel?
    sha256 "ad1686d06eeb5e1dec8b071c6e12160f6276654d9f2e304ae1f1a67d6f660606"
    url "https://releases.mondoo.com/mql/14.15.0/mql_14.15.0_darwin_amd64.tar.gz"
  else
    sha256 "f1d9f71ebc21361fe27f3c60f56caa5ac9828858a8b73da3adb8b84b792062ff"
    url "https://releases.mondoo.com/mql/14.15.0/mql_14.15.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

