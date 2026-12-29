
# Copyright Mondoo, Inc. 2026
# SPDX-License-Identifier: BUSL-1.1

class Cnspec < Formula
  desc "Cloud-Native Security and Policy Framework"
  homepage "https://mondoo.com"
  version "14.25.0"
  depends_on "mql"

  if Hardware::CPU.intel?
    sha256 "b963f4357a64a619e0adb09dbaa35ed39c6b02327c26c016f8618d2b340d6f8b"
    url "https://releases.mondoo.com/cnspec/14.25.0/cnspec_14.25.0_darwin_amd64.tar.gz"
  else
    sha256 "89db82fd0a74c20be12eca872f1c1264635ada65d0d527c12a604e153008ec23"
    url "https://releases.mondoo.com/cnspec/14.25.0/cnspec_14.25.0_darwin_arm64.tar.gz"
  end

  def install
    bin.install "cnspec"
    bin.install_symlink "cnspec" => "cnquery"
  end

  test do
    system "#{bin}/cnspec --version"
  end
end

