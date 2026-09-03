class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  version "0.4.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.4.0/dnsforge-macos-arm64.tar.gz"
      sha256 "dfc60531ddaaec6194821e11d69b59d8f107bf54f1103c9573c65bb850f87a09"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.4.0/dnsforge-macos-amd64.tar.gz"
      sha256 "68a09b69ec384dd359ae3a890c4a956d5f2c7d241a01a3f12aa08edc7d059b61"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.4.0/dnsforge-linux-arm64.tar.gz"
      sha256 "88cb526df1958771717bef392c0e7faa64e2d0ea82a707ac20c5a075c17b9a53"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.4.0/dnsforge-linux-amd64.tar.gz"
      sha256 "7d086c43f934b4dcdc7a039d2da4037633315c0d43a3f16fda51ce62044accc7"
    end
  end

  def install
    bin.install "dnsforge"
  end

  test do
    assert_match "Declarative DNS zone manager", shell_output("#{bin}/dnsforge --help")
  end
end
