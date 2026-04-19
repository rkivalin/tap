class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  version "0.1.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-macos-arm64.tar.gz"
      sha256 "25c83344ca3ebb80de7abbe5c1e97b93c0378fa3c22781f5c8d47adb461617df"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-macos-amd64.tar.gz"
      sha256 "e454482e12f71341e3c8d6df1da213f5eda1d84a4bb0745f592b0c8f6bab95f4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-linux-arm64.tar.gz"
      sha256 "7ea051aebda0940082bcf9068bb2017902101858b18fd732d541d183d1f58080"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.1.0/dnsforge-linux-amd64.tar.gz"
      sha256 "609f1456a8df9f802eac1b764d6580c8de580d2f0dd7f8cc78937dc445a72ddd"
    end
  end

  def install
    bin.install "dnsforge"
  end

  test do
    assert_match "Declarative DNS zone manager", shell_output("#{bin}/dnsforge --help")
  end
end
