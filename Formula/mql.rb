
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.20.0"
  

  if Hardware::CPU.intel?
    sha256 "82a02c2d7d2310e4ae7214be1ff4defeb87a686385a4da6fdc554e9c46346162"
    url "https://releases.mondoo.com/mql/14.20.0/mql_14.20.0_darwin_amd64.tar.gz"
  else
    sha256 "f75804317d6a4e8c7f3ade94dcc1e4ebba79a981099dfd8463fc89b6d7a4232a"
    url "https://releases.mondoo.com/mql/14.20.0/mql_14.20.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

