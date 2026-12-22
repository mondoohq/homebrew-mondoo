
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.24.0"
  

  if Hardware::CPU.intel?
    sha256 "fc3b895b7adc7262732c8cc5673c23a9016be7c005bd1400c7bd626be67cf1cf"
    url "https://releases.mondoo.com/mql/14.24.0/mql_14.24.0_darwin_amd64.tar.gz"
  else
    sha256 "6acea5d4cc83a7658fdd01ca2c068ebcba28a7aa03b611d503a00dc789c8c9ac"
    url "https://releases.mondoo.com/mql/14.24.0/mql_14.24.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

