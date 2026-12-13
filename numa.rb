class Numa < Formula
  desc "Portable DNS resolver with ad blocking, .numa local service proxy, and developer overrides"
  homepage "https://github.com/razvandimescu/numa"
  license "MIT"
  version "0.25.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.3/numa-macos-aarch64.tar.gz"
      sha256 "63a92b7299e1b7e4499e79dd8834d9bfb7102dea6554c39e4b311a3336b206ab"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.3/numa-macos-x86_64.tar.gz"
      sha256 "93803f61ae9efe52a40c74511cf3fa1a41729e1ec536bcfd56c218daa2c6f148"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.3/numa-linux-aarch64.tar.gz"
      sha256 "1e005b52b91d567cc2252bfc80525720f279beead5243f8443cc4e1eb4021045"
    else
      url "https://github.com/razvandimescu/numa/releases/download/v0.25.3/numa-linux-x86_64.tar.gz"
      sha256 "52e19175fb2ddf38d3b9c6887c3d427d1fc9e89285be00fcb706bafc50187319"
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
