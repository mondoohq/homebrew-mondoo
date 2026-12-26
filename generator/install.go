// Copyright Mondoo, Inc. 2026
// SPDX-License-Identifier: BUSL-1.1

package main

import (
	"fmt"
	"io"
	"net/http"
	"regexp"
	"strings"
)

// installBaseUrl serves release metadata for an explicit version, so artifacts
// can be resolved without depending on what "latest" currently points to.
var installBaseUrl = "https://install.mondoo.com/package"

var (
	versionPattern = regexp.MustCompile(`^\d+\.\d+\.\d+(?:-[\w.]+)?$`)
	sha256Pattern  = regexp.MustCompile(`^[0-9a-f]{64}$`)
)

// normalizeVersion strips a leading "v" and validates the version number.
func normalizeVersion(version string) (string, error) {
	v := strings.TrimPrefix(strings.TrimSpace(version), "v")
	if !versionPattern.MatchString(v) {
		return "", fmt.Errorf("invalid version %q", version)
	}
	return v, nil
}

func fetchInstall(pkg, platform, arch, filetype, version, method string) (string, error) {
	url := fmt.Sprintf("%s/%s/%s/%s/%s/%s/%s", installBaseUrl, pkg, platform, arch, filetype, version, method)
	resp, err := http.Get(url)
	if err != nil {
		return "", err
	}
	defer resp.Body.Close()
	data, err := io.ReadAll(resp.Body)
	if err != nil {
		return "", err
	}
	if resp.StatusCode != http.StatusOK {
		return "", fmt.Errorf("GET %s: %s: %s", url, resp.Status, strings.TrimSpace(string(data)))
	}
	return strings.TrimSpace(string(data)), nil
}

// fetchLatestVersion resolves the current release version of a package.
func fetchLatestVersion(pkg, platform, arch, filetype string) (string, error) {
	v, err := fetchInstall(pkg, platform, arch, filetype, "latest", "version")
	if err != nil {
		return "", err
	}
	return normalizeVersion(v)
}

// fetchSha256 returns the checksum of the artifact for exactly the given version.
func fetchSha256(pkg, platform, arch, filetype, version string) (string, error) {
	h, err := fetchInstall(pkg, platform, arch, filetype, version, "sha256")
	if err != nil {
		return "", err
	}
	if !sha256Pattern.MatchString(h) {
		return "", fmt.Errorf("unexpected sha256 for %s %s/%s/%s %s: %q", pkg, platform, arch, filetype, version, h)
	}
	return h, nil
}
