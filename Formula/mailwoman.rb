class Mailwoman < Formula
  desc "Offline address intelligence CLI for parsing, geocoding, and matching"
  homepage "https://mailwoman.post"
  url "https://registry.npmjs.org/mailwoman/-/mailwoman-14.0.1.tgz"
  sha256 "1842f1972aab1bead837ebda9583723c59d5505ae1f3c80ae46d406a9bacab89"
  # Dual-licensed: AGPL-3.0-only OR LicenseRef-Commercial
  license "AGPL-3.0-only"

  depends_on "node"

  allow_network_access! :build

  def install
    # Homebrew's std_npm_args sets --min-release-age=1, which rejects sibling
    # @mailwoman/* packages published in the same coordinated release within 24h.
    system "npm", "install", *std_npm_args, "--no-min-release-age"
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailwoman --version")
    assert_match version.to_s, shell_output("#{bin}/mw --version")

    output = shell_output("CI=true #{bin}/mailwoman parse '350 5th Ave, New York, NY 10118' --format json")
    parsed = JSON.parse(output)
    assert_equal "350", parsed["house_number"]
    assert_equal "5th", parsed["street"]
    assert_equal "Ave", parsed["street_suffix"]
    assert_equal "New York", parsed["locality"]
    assert_equal "NY", parsed["region"]
    assert_equal "10118", parsed["postcode"]
  end
end
