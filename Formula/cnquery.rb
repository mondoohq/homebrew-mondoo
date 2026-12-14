
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnquery < Formula
  desc "Transitional package for cnquery to cnspec migration"
  homepage "https://mondoo.com"
  version "14.21.0"
  depends_on "cnspec"

  if Hardware::CPU.intel?
    sha256 "2324a1a9e3cde47cacf5bdb49bb941197c2997db3aa5ba3aad575a7fc78595e5"
    url "https://releases.mondoo.com/cnspec/14.21.0/cnspec_14.21.0_darwin_amd64.tar.gz"
  else
    sha256 "2ce117c6bdfabe3d83667d0e19efaff5502f8dc102d9a26bde7e6dd8725268d3"
    url "https://releases.mondoo.com/cnspec/14.21.0/cnspec_14.21.0_darwin_arm64.tar.gz"
  end

  def install
    # Transitional package: cnspec provides the cnquery symlink
  end

  test do
    system Formula["cnspec"].opt_bin/"cnspec", "--version"
  end
end

