class Numa < Formula
  desc "Portable DNS resolver with ad blocking, .numa local service proxy, and developer overrides"
  homepage "https://github.com/razvandimescu/numa"
  license "MIT"
  version "0.26.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.26.0/numa-macos-aarch64.tar.gz"
      sha256 "6d7afb6246dfc9f39726a3011c3ff6652f51672dfa03c9b8444a666ee174904e"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.26.0/numa-macos-x86_64.tar.gz"
      sha256 "5ba18af39b10565f2a78a0cb246d3f8a566e2b7bda4e827f9278fa00df779e66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.26.0/numa-linux-aarch64.tar.gz"
      sha256 "4274db600d67759720e512fa418ac20f4381f2f74e80078f3a671a59d9a7fa1d"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.26.0/numa-linux-x86_64.tar.gz"
      sha256 "430421e48458733adc28b4e75d302d1b6ef5c12972f15e587361305bd9305f80"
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
