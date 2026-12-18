class Natty < Formula
  desc "TCP services by name between two keys, through a natty relay"
  homepage "https://github.com/razvandimescu/natty"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/natty/releases/download/v0.1.0/natty-macos-aarch64.tar.gz"
      sha256 "65581cc4964d6a23d83a2f40b1b54c10e675dd31bc5528c5e0b8f2f223aae967"
    else
      url "https://github.com/razvandimescu/natty/releases/download/v0.1.0/natty-macos-x86_64.tar.gz"
      sha256 "9713c487f749a5bb0aaf9fb9b9fd7fdd66f9e03e8417b9dc5f436176d31a674e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/natty/releases/download/v0.1.0/natty-linux-aarch64.tar.gz"
      sha256 "9ddef9eea81ee8c781dd7a238259c3d24295a8ade01044fa8d8649204631b879"
    else
      url "https://github.com/razvandimescu/natty/releases/download/v0.1.0/natty-linux-x86_64.tar.gz"
      sha256 "de4c0d11254f07b620f0f8c2a9e775d2c0f024012d6544c69f95eb122fb1cf6d"
    end
  end

  def install
    bin.install "natty"
  end

  test do
    ENV["NATTY_KEY"] = testpath/"key"
    assert_match(/\A[a-z0-9]{52}\n\z/, shell_output("#{bin}/natty key"))
  end
end
