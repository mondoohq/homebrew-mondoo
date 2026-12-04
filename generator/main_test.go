// Copyright Mondoo, Inc. 2026
// SPDX-License-Identifier: BUSL-1.1

package main

import (
	"bytes"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
)

func TestFormulaCnspec(t *testing.T) {
	formula := &Formula{
		Class:       "Cnspec",
		Desc:        "Cloud-Native Security and Policy Framework",
		Homepage:    "https://mondoo.com",
		Version:     "5.0.0",
		Binary:      "cnspec",
		Sha256Amd64: "abc",
		Sha256Arm64: "efg",
	}

	buf := new(bytes.Buffer)
	err := formula.Render(buf)
	require.Nil(t, err)

	expected := "\n# Copyright Mondoo, Inc. 2026\n# SPDX-License-Identifier: BUSL-1.1\n\nclass Cnspec < Formula\n  desc \"Cloud-Native Security and Policy Framework\"\n  homepage \"https://mondoo.com\"\n  version \"5.0.0\"\n  depends_on \"mql\"\n\n  if Hardware::CPU.intel?\n    sha256 \"abc\"\n    url \"https://releases.mondoo.com/cnspec/5.0.0/cnspec_5.0.0_darwin_amd64.tar.gz\"\n  else\n    sha256 \"efg\"\n    url \"https://releases.mondoo.com/cnspec/5.0.0/cnspec_5.0.0_darwin_arm64.tar.gz\"\n  end\n\n  def install\n    bin.install \"cnspec\"\n    bin.install_symlink \"cnspec\" => \"cnquery\"\n  end\n\n  test do\n    system \"#{bin}/cnspec --version\"\n  end\nend\n"
	assert.Equal(t, expected, buf.String())
}

func TestFormulaMql(t *testing.T) {
	formula := &Formula{
		Class:       "Mql",
		Desc:        "MQL - Asset Inventory Query Language",
		Homepage:    "https://mondoo.com",
		Version:     "5.0.0",
		Binary:      "mql",
		Sha256Amd64: "abc",
		Sha256Arm64: "efg",
	}

	buf := new(bytes.Buffer)
	err := formula.Render(buf)
	require.Nil(t, err)

	expected := "\n# Copyright Mondoo, Inc. 2026\n# SPDX-License-Identifier: BUSL-1.1\n\nclass Mql < Formula\n  desc \"MQL - Asset Inventory Query Language\"\n  homepage \"https://mondoo.com\"\n  version \"5.0.0\"\n  \n\n  if Hardware::CPU.intel?\n    sha256 \"abc\"\n    url \"https://releases.mondoo.com/mql/5.0.0/mql_5.0.0_darwin_amd64.tar.gz\"\n  else\n    sha256 \"efg\"\n    url \"https://releases.mondoo.com/mql/5.0.0/mql_5.0.0_darwin_arm64.tar.gz\"\n  end\n\n  def install\n    bin.install \"mql\"\n  end\n\n  test do\n    system \"#{bin}/mql --version\"\n  end\nend\n"
	assert.Equal(t, expected, buf.String())
}

func TestFormulaCnqueryTransitional(t *testing.T) {
	formula := &Formula{
		Class:       "Cnquery",
		Desc:        "Transitional package for cnquery to cnspec migration",
		Homepage:    "https://mondoo.com",
		Version:     "5.0.0",
		Binary:      "cnspec",
		Sha256Amd64: "abc",
		Sha256Arm64: "efg",
	}

	buf := new(bytes.Buffer)
	err := formula.Render(buf)
	require.Nil(t, err)

	expected := "\n# Copyright Mondoo, Inc. 2026\n# SPDX-License-Identifier: BUSL-1.1\n\nclass Cnquery < Formula\n  desc \"Transitional package for cnquery to cnspec migration\"\n  homepage \"https://mondoo.com\"\n  version \"5.0.0\"\n  depends_on \"cnspec\"\n\n  if Hardware::CPU.intel?\n    sha256 \"abc\"\n    url \"https://releases.mondoo.com/cnspec/5.0.0/cnspec_5.0.0_darwin_amd64.tar.gz\"\n  else\n    sha256 \"efg\"\n    url \"https://releases.mondoo.com/cnspec/5.0.0/cnspec_5.0.0_darwin_arm64.tar.gz\"\n  end\n\n  def install\n    # Transitional package: cnspec provides the cnquery symlink\n  end\n\n  test do\n    system Formula[\"cnspec\"].opt_bin/\"cnspec\", \"--version\"\n  end\nend\n"
	assert.Equal(t, expected, buf.String())
}

func TestCask(t *testing.T) {
	cask := &Cask{
		Pkg:      "mondoo",
		Desc:     "Mondoo",
		Homepage: "https://mondoo.com",
		Version:  "5.0.0",
		Binary:   "mondoo",
		Sha256:   "abc",
	}

	buf := new(bytes.Buffer)
	err := cask.Render(buf)
	require.Nil(t, err)

	expected := "\n# Copyright Mondoo, Inc. 2026\n# SPDX-License-Identifier: BUSL-1.1\n\ncask \"mondoo\" do\n  name \"Mondoo\"\n  desc \"Mondoo\"\n  version \"5.0.0\"\n  homepage \"https://mondoo.com\"\n\n  url \"https://releases.mondoo.com/mondoo/#{version}/mondoo_#{version}_darwin_universal.pkg\"\n  sha256 \"abc\"\n\n  livecheck do\n    url \"https://releases.mondoo.com/mondoo/latest/index.html\"\n    regex(%r{href='\\.\\./(\\d+(?:\\.\\d+)+)}i)\n  end\n\n  pkg \"mondoo_#{version}_darwin_universal.pkg\"\n\n  uninstall script: {\n    executable: \"/Library/Mondoo/uninstall.sh\",\n    sudo:       true,\n  }\n\n  zap trash: [\n    \"/Library/Mondoo\",\n    \"/etc/opt/mondoo\",\n    \"/usr/local/bin/mondoo\",\n    \"/Library/LaunchDaemons/io.mondoo.client.plist\",\n  ]\nend\n"
	assert.Equal(t, expected, buf.String())
}

func TestNormalizeVersion(t *testing.T) {
	v, err := normalizeVersion("v14.17.0")
	require.NoError(t, err)
	assert.Equal(t, "14.17.0", v)

	v, err = normalizeVersion("14.18.0-rc1")
	require.NoError(t, err)
	assert.Equal(t, "14.18.0-rc1", v)

	for _, bad := range []string{"", "latest", "14.17", "1.2.3/../x"} {
		_, err := normalizeVersion(bad)
		assert.Error(t, err, bad)
	}
}

func TestFetchSha256UsesPinnedVersion(t *testing.T) {
	hash := strings.Repeat("a", 64)
	var gotPath string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		gotPath = r.URL.Path
		if strings.Contains(r.URL.Path, "/9.9.9/") {
			http.Error(w, "internal server error", http.StatusInternalServerError)
			return
		}
		w.Write([]byte(hash + "\n"))
	}))
	defer srv.Close()

	old := installBaseUrl
	installBaseUrl = srv.URL + "/package"
	defer func() { installBaseUrl = old }()

	got, err := fetchSha256("cnspec", "darwin", "arm64", "tar.gz", "14.17.0")
	require.NoError(t, err)
	assert.Equal(t, hash, got)
	assert.Equal(t, "/package/cnspec/darwin/arm64/tar.gz/14.17.0/sha256", gotPath)

	_, err = fetchSha256("cnspec", "darwin", "arm64", "tar.gz", "9.9.9")
	assert.Error(t, err)
}
