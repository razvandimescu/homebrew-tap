class Natty < Formula
  desc "TCP services by name between two keys, through a natty relay"
  homepage "https://github.com/razvandimescu/natty"
  version "0.0.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/natty/releases/download/v0.0.4/natty-macos-aarch64.tar.gz"
      sha256 "a7158e4c965476d927bfe16c426bb5ffa7a1cf2f9e3118dbc694b8a489f290c8"
    else
      url "https://github.com/razvandimescu/natty/releases/download/v0.0.4/natty-macos-x86_64.tar.gz"
      sha256 "a1d5017632e283ff9e79a6fce6ee2325042df4841f490de8048a503673c1b83c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/razvandimescu/natty/releases/download/v0.0.4/natty-linux-aarch64.tar.gz"
      sha256 "453d239f2bf5381fc66948106fc45fa458be3989d6bbadc9322da75caf80a214"
    else
      url "https://github.com/razvandimescu/natty/releases/download/v0.0.4/natty-linux-x86_64.tar.gz"
      sha256 "768afb47a0c7e1c92c4688b600e24d939412877866e4156eb24800da514e767a"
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
