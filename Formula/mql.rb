
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.16.0"
  

  if Hardware::CPU.intel?
    sha256 "3aa1de9519c72b6210da22b66e26b22dc5d3579d04a022d0c617a7d3afb43c7e"
    url "https://releases.mondoo.com/mql/14.16.0/mql_14.16.0_darwin_amd64.tar.gz"
  else
    sha256 "7f6ac2f5821f21ad9f0faa69fdff2dae7b89b7e137f6f8f9a24727f889c6c6c8"
    url "https://releases.mondoo.com/mql/14.16.0/mql_14.16.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

