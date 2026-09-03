class Dnsforge < Formula
  desc "Declarative DNS zone manager with Rhai scripting"
  homepage "https://github.com/rkivalin/dnsforge"
  version "0.3.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.3.0/dnsforge-macos-arm64.tar.gz"
      sha256 "12630e662e95aed44c25bec8037190e3bf296f4172e8e4033c540e8ae30543c6"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.3.0/dnsforge-macos-amd64.tar.gz"
      sha256 "08fe93b7b49b70baa1dd1ab93bf77d1d5b0413aec587bbf44abbace9874469a4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.3.0/dnsforge-linux-arm64.tar.gz"
      sha256 "f55b41f61dff60e4f8e617548eae2d144ca5bc4242af9b01141d3a43463ef2d9"
    else
      url "https://github.com/rkivalin/dnsforge/releases/download/v0.3.0/dnsforge-linux-amd64.tar.gz"
      sha256 "dd7cb0a39051cca4b6fd5f18140de252e0f547776122f6047b243fa2db547ceb"
    end
  end

  def install
    bin.install "dnsforge"
  end

  test do
    assert_match "Declarative DNS zone manager", shell_output("#{bin}/dnsforge --help")
  end
end
