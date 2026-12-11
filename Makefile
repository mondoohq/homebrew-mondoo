# Usage: make update VERSION=14.17.0
# Without VERSION the latest release is resolved. Always set it for releases, so
# every file is generated for the same version.
update:
	cd generator && go run . formula cnquery $(VERSION) > ../Formula/cnquery.rb
	cd generator && go run . formula cnspec  $(VERSION) > ../Formula/cnspec.rb
	cd generator && go run . formula mql     $(VERSION) > ../Formula/mql.rb
	cd generator && go run . cask mondoo-cli $(VERSION) > ../Casks/mondoo-cli.rb  # Backwards compatibility
	cd generator && go run . cask mondoo     $(VERSION) > ../Casks/mondoo.rb

# Copywrite Check Tool: https://github.com/hashicorp/copywrite
license: license/headers/check

license/headers/check:
	copywrite headers --plan

license/headers/apply:
	copywrite headers
