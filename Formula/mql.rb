
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.19.0"
  

  if Hardware::CPU.intel?
    sha256 "3514fc5a07e8f158866b250b51dbe4036c47076fbb8829ad3c5ef39678e6b247"
    url "https://releases.mondoo.com/mql/14.19.0/mql_14.19.0_darwin_amd64.tar.gz"
  else
    sha256 "4bc6255bbef3ee1f28bc1d26fe21cce0367ad7d9214c9d577fcfae85f168f4b7"
    url "https://releases.mondoo.com/mql/14.19.0/mql_14.19.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

