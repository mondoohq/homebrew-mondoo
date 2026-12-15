
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.22.0"
  

  if Hardware::CPU.intel?
    sha256 "98afd28a79c85819bf16fb04f3670e6f5be225202ca55801c126baedd1e6f9de"
    url "https://releases.mondoo.com/mql/14.22.0/mql_14.22.0_darwin_amd64.tar.gz"
  else
    sha256 "04b31c299200901be82ccc31acd7a1e8bc862b7530dcb991ce7822b0aedb939e"
    url "https://releases.mondoo.com/mql/14.22.0/mql_14.22.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

