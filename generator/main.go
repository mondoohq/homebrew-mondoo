// Copyright Mondoo, Inc. 2026
// SPDX-License-Identifier: BUSL-1.1

package main

import (
	"bytes"
	"fmt"
	"log"
	"os"
)

type product struct {
	desc     string
	homepage string
	binary   string
	class    string
	pkg      string
}

var products = map[string]product{
	"mondoo": {
		desc:     "Mondoo Enterprise Package for cnquery and cnspec",
		homepage: "https://mondoo.com",
		binary:   "mondoo",
		class:    "Mondoo",
		pkg:      "mondoo",
	},
	"mondoo-cli": {
		desc:     "Mondoo Enterprise Package for cnquery and cnspec",
		homepage: "https://mondoo.com",
		binary:   "mondoo",
		class:    "Mondoo",
		pkg:      "mondoo-cli",
	},
	"cnquery": {
		desc:     "Transitional package for cnquery to cnspec migration",
		homepage: "https://mondoo.com",
		binary:   "cnspec",
		class:    "Cnquery",
	},
	"cnspec": {
		desc:     "Cloud-Native Security and Policy Framework",
		homepage: "https://mondoo.com",
		binary:   "cnspec",
		class:    "Cnspec",
	},
	"mql": {
		desc:     "MQL - Asset Inventory Query Language",
		homepage: "https://mondoo.com",
		binary:   "mql",
		class:    "Mql",
	},
}

// Usage: go run . <formula|cask> <product> [version]
// The version can also be set via the VERSION environment variable. If neither
// is given, the latest release is resolved. Pass an explicit version during
// releases so every generated file references the same, already published release.
// Example: go run . formula cnspec 14.17.0
func main() {
	if len(os.Args) < 3 || len(os.Args) > 4 {
		log.Fatal("usage: <formula|cask> <product> [version]")
	}

	kind := os.Args[1]
	product, ok := products[os.Args[2]]
	if !ok {
		log.Fatalf("unknown product %q", os.Args[2])
	}

	version := os.Getenv("VERSION")
	if len(os.Args) == 4 {
		version = os.Args[3]
	}

	buf := new(bytes.Buffer)
	switch kind {
	case "formula":
		v, err := resolveVersion(product.binary, version, "darwin", "arm64", "tar.gz")
		if err != nil {
			log.Fatal(err)
		}
		formula := &Formula{
			Class:    product.class,
			Desc:     product.desc,
			Homepage: product.homepage,
			Binary:   product.binary,
			Version:  v,
		}
		if formula.Sha256Amd64, err = fetchSha256(product.binary, "darwin", "amd64", "tar.gz", v); err != nil {
			log.Fatal(err)
		}
		if formula.Sha256Arm64, err = fetchSha256(product.binary, "darwin", "arm64", "tar.gz", v); err != nil {
			log.Fatal(err)
		}
		if err := formula.Render(buf); err != nil {
			log.Fatal(err)
		}
	case "cask":
		v, err := resolveVersion(product.binary, version, "darwin", "universal", "pkg")
		if err != nil {
			log.Fatal(err)
		}
		cask := &Cask{
			Pkg:      product.pkg,
			Desc:     product.desc,
			Homepage: product.homepage,
			Binary:   product.binary,
			Version:  v,
		}
		if cask.Sha256, err = fetchSha256(product.binary, "darwin", "universal", "pkg", v); err != nil {
			log.Fatal(err)
		}
		if err := cask.Render(buf); err != nil {
			log.Fatal(err)
		}
	default:
		log.Fatalf("unknown type %q, need 'formula' or 'cask'", kind)
	}

	fmt.Println(buf.String())
}

func resolveVersion(pkg, version, platform, arch, filetype string) (string, error) {
	if version == "" {
		return fetchLatestVersion(pkg, platform, arch, filetype)
	}
	return normalizeVersion(version)
}
