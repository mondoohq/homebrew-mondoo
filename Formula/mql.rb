
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.17.0"
  

  if Hardware::CPU.intel?
    sha256 "da4627d75414c0fbeeb7673bb962e207a4aee54a139029c0d856d1518e0a5193"
    url "https://releases.mondoo.com/mql/14.17.0/mql_14.17.0_darwin_amd64.tar.gz"
  else
    sha256 "1f8d457a88c20e86923b4dfa4b8755afe7b70237fd7c300f274c68269e341da1"
    url "https://releases.mondoo.com/mql/14.17.0/mql_14.17.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

