
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.21.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "2324a1a9e3cde47cacf5bdb49bb941197c2997db3aa5ba3aad575a7fc78595e5"
    url "https://releases.mondoo.com/cnspec/14.21.0/cnspec_14.21.0_darwin_amd64.tar.gz"
  else
    sha256 "2ce117c6bdfabe3d83667d0e19efaff5502f8dc102d9a26bde7e6dd8725268d3"
    url "https://releases.mondoo.com/cnspec/14.21.0/cnspec_14.21.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

