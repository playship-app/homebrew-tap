class PlayshipDoctor < Formula
  desc "Zero-dependency, 100% offline Google Play pre-release doctor for .aab and .apk"
  homepage "https://github.com/playship-app/playship-doctor"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/playship-app/playship-doctor/releases/download/v#{version}/playship-doctor-aarch64-apple-darwin.tar.gz"
      sha256 "f16cd61b66a708c9acbd81b4cba3c9c070ca728c0d6fd7d376c42c371ec74fd6"
    else
      url "https://github.com/playship-app/playship-doctor/releases/download/v#{version}/playship-doctor-x86_64-apple-darwin.tar.gz"
      sha256 "cfc841b19329cda05cb601dde777e3d436d218418c8e8e48d2d2cbdefb4fe47c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/playship-app/playship-doctor/releases/download/v#{version}/playship-doctor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c37287279db2152e6f172f8ed1ac86e47339159c90cb7f08622fe30e3cdf838"
    else
      url "https://github.com/playship-app/playship-doctor/releases/download/v#{version}/playship-doctor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb5bef6e45a0c2d8981501c2d683428dc4be089c1fbf15a6aeda894763a7cb33"
    end
  end

  def install
    bin.install "playship-doctor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/playship-doctor --version")
  end
end
