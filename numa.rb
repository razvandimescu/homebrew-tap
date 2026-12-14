class Numa < Formula
  desc "Portable DNS resolver with ad blocking, .numa local service proxy, and developer overrides"
  homepage "https://github.com/razvandimescu/numa"
  license "MIT"
  version "0.25.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.4/numa-macos-aarch64.tar.gz"
      sha256 "d4301bb0787800cef63dc92e370f0894f01a4634bb928ed6974aa9bf16d95160"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.4/numa-macos-x86_64.tar.gz"
      sha256 "2757a3816ecba98cbebb7c6de53e68a6a93a20915028d15971c5d6ddf58e3b15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.4/numa-linux-aarch64.tar.gz"
      sha256 "195dc95ecfa9c97992877cff089f2ff3d8d4de29a2c4661cb1a0f16130c7b146"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.4/numa-linux-x86_64.tar.gz"
      sha256 "e6ccb1828f25c85dbfedfe98ff09ae09ae89df04885b9d2990672341bf368c50"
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
