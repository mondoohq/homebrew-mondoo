
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.21.0"
  

  if Hardware::CPU.intel?
    sha256 "6db9afca56da665e76ecf4c92be66d2d8d8b6c0b0b8947407924e6926c9222af"
    url "https://releases.mondoo.com/mql/14.21.0/mql_14.21.0_darwin_amd64.tar.gz"
  else
    sha256 "a02dd6d226349080459d3f5e3a9e7babe629c2648b32ac91873655d30fe37305"
    url "https://releases.mondoo.com/mql/14.21.0/mql_14.21.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

