class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  version "0.1.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-macos-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-macos-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "dnsforge"
  end

  test do
    assert_match "Declarative DNS zone manager", shell_output("#{bin}/dnsforge --help")
  end
end
