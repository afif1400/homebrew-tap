class ArcLang < Formula
  desc "Minimal, LLM-native architecture diagram language and renderer"
  homepage "https://github.com/afif1400/arc"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-aarch64-apple-darwin.tar.gz"
      sha256 "a7c6f35ea5fa48b225b8fb53a07743b42c66eef1dca30405caa38792473d492b"
    else
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-x86_64-apple-darwin.tar.gz"
      sha256 "b35ddc29642f0e85fe61bccb700e811fd73a6e0fe78c6746a5b2e3e16b24c4cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf20a9020603688fef9ac72b90968ab687eb7d8743ec27e3a7d8d06ef78aefe8"
    else
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6dbf342e12a7e8b362a025206d5e70430e76e90dc84708ae9e03ce09842eaf48"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    (testpath/"test.arc").write <<~ARC
      service API "Main API"
      db Database "PostgreSQL"
      API -> Database "queries"
    ARC
    system "#{bin}/arc", "validate", testpath/"test.arc"
  end
end
