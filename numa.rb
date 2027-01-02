class Numa < Formula
  desc "Portable DNS resolver with ad blocking, .numa local service proxy, and developer overrides"
  homepage "https://github.com/razvandimescu/numa"
  license "MIT"
  version "0.27.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.27.0/numa-macos-aarch64.tar.gz"
      sha256 "b8cc9c5398cd74f290ffd7ad0dadc023b3e62bf6e647faf80884d513ef2071b7"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.27.0/numa-macos-x86_64.tar.gz"
      sha256 "686b272c97a757c851d8704d8a1c3029107ffefea0ae68268fc8b81d8c7e1ec7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.27.0/numa-linux-aarch64.tar.gz"
      sha256 "c9610f617456a28ac27ea1b3c9651c62b9afb27d075206062eb552e699071d56"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.27.0/numa-linux-x86_64.tar.gz"
      sha256 "891d5152649edb3331a0c2991a95ed370ad2e8a051329431c5a592550e5b14ad"
    end
  end

  def install
    bin.install "numa"
  end

  def caveats
    <<~EOS
      Numa requires root to bind port 53:
        sudo numa                    # start the DNS server
        sudo numa install            # set as system DNS
        sudo numa service start      # run as persistent service

      Dashboard: http://localhost:5380
    EOS
  end

  test do
    assert_match "numa", shell_output("#{bin}/numa --version")
  end
end
