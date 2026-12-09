class Parole < Formula
  desc "Keeps real API keys away from AI coding agents"
  homepage "https://parole.sh"
  url "https://github.com/singularityguild/parole/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "55dd71f52ec7de26b20c37a3f7e121c076495d3ec762e9d1c9ae9260c35bae5b"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/singularityguild/parole.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/parole")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parole --version")
    ENV["PAROLE_DISABLE_KEYCHAIN"] = "1"
    system bin/"parole", "--home", testpath/"h", "init", "--yes"
    assert_path_exists testpath/"h/ca.crt.pem"
  end
end
