class BacnetKit < Formula
  desc "Find, read and command BACnet devices"
  homepage "https://hupe1980.github.io/bacnet-kit/"
  url "https://static.crates.io/crates/bacnet-kit/bacnet-kit-0.2.0.crate"
  version "0.2.0"
  sha256 "71454e6e8672095eaa50ceec20d0389c3fb3d6f0f17ef7e4d3e33598c97f418c"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(features: ["sc-node"])
  end

  test do
    assert_equal "bacnet-kit #{version}", shell_output("#{bin}/bacnet-kit --version").strip
    assert_match "TARGET-VMAC", shell_output("#{bin}/bacnet-kit sc-read --help")
    assert_match "TOKEN (0)", shell_output("#{bin}/bacnet-kit mstp-frame 55ff000102000040")
  end
end
