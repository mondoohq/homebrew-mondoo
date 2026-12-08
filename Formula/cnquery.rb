
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.19.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "01350eddf45f419dc73b7dd930dd192bb74018e41af4650a9d24a0a1c23e5398"
    url "https://releases.mondoo.com/cnspec/14.19.0/cnspec_14.19.0_darwin_amd64.tar.gz"
  else
    sha256 "64a87b058c816f02bce8898e124fed7ffb1acf7da0e41aac647f4fd5dcb73284"
    url "https://releases.mondoo.com/cnspec/14.19.0/cnspec_14.19.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

