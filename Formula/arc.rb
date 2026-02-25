class Arc < Formula
  desc "Minimal, LLM-native architecture diagram language and renderer"
  homepage "https://github.com/afif1400/arc"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/afif1400/arc/releases/download/v#{version}/arc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER"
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
