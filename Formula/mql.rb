
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.20.1"
  

  if Hardware::CPU.intel?
    sha256 "568df39a1530c356156111f838125885b1a529dd27ab97d9f17b5872d02b339f"
    url "https://releases.mondoo.com/mql/14.20.1/mql_14.20.1_darwin_amd64.tar.gz"
  else
    sha256 "22f9c9fad4563734a3093127ead176f2419f18ef5d48cab146242d559cdd827a"
    url "https://releases.mondoo.com/mql/14.20.1/mql_14.20.1_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

