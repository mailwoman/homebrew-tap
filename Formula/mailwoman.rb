class Mailwoman < Formula
  desc "Offline neural postal-address parser, geocoder, and POI search CLI"
  homepage "https://mailwoman.post"
  url "https://registry.npmjs.org/mailwoman/-/mailwoman-13.1.0.tgz"
  sha256 "264a0314a5e38a01bf9fdb0ce901782c41835d2c31dea42e2b7c05d523921fdc"
  # Dual-licensed: AGPL-3.0-only OR LicenseRef-Commercial
  license "AGPL-3.0-only"

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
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
