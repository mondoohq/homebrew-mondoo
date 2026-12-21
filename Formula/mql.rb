
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Mql < Formula
  desc "MQL - Asset Inventory Query Language"
  homepage "https://mondoo.com"
  version "14.23.0"
  

  if Hardware::CPU.intel?
    sha256 "8af4363463a11bc3d718db4ca23efc61e1154f679a170523df95b2cde37e07bd"
    url "https://releases.mondoo.com/mql/14.23.0/mql_14.23.0_darwin_amd64.tar.gz"
  else
    sha256 "0d4c56d0415dc7c39668a5bff24aee2809b6659b6b806327871dd2dbb7aea48b"
    url "https://releases.mondoo.com/mql/14.23.0/mql_14.23.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "mql"
  end

  test do
    system "#{bin}/mql --version"
  end
end

