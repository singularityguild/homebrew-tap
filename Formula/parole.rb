class Parole < Formula
  desc "Keeps real API keys away from AI coding agents"
  homepage "https://parole.sh"
  url "https://github.com/singularityguild/parole/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "80ce8488efbac897e75355b9d9832f9daaf3dbb7e32abef3ea51b00e4a8f46e7"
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
