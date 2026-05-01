class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  version "0.2.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.2.0/dnsforge-macos-arm64.tar.gz"
      sha256 "a344fe333e149d8db89956b06ebaacba87b3d526b32c297a09ed60b5cbf30106"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.2.0/dnsforge-macos-amd64.tar.gz"
      sha256 "dbc691d615a244ffba7db5965e5eccd73d2eb30a8e2b90d67c3296c62fdba15c"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.2.0/dnsforge-linux-arm64.tar.gz"
      sha256 "8276a457859e1d3c828c5df0313fb9f558b27b6a24a55b083f096b8b73475c32"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.2.0/dnsforge-linux-amd64.tar.gz"
      sha256 "073153063501252a91bb0a9d948ec6f94d8f9adca453889ecaa1d46c23a9fa63"
    end
  end

  def install
    bin.install "dnsforge"
  end

  test do
    assert_match "Declarative DNS zone manager", shell_output("#{bin}/dnsforge --help")
  end
end
