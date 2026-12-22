class Moonstone < Formula
  desc "Reliable Lua environments, ready at a snap"
  homepage "https://moonstone.sh"
  version "0.12.0"
  revision 0
  
  if OS.mac? && Hardware::CPU.arm?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-aarch64-macos.tar.gz"
    sha256 "86e29ab6be6584dc2930d6b71096cbb30dae98064256a45f4b01e8e20ab847b1"
  end

  if OS.mac? && Hardware::CPU.intel?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-x86_64-macos.tar.gz"
    sha256 "4adf711546486f3626ae7ec77c2089493b7d5481aa6713c0c1e5a6530dd3abdd"
  end

  if OS.linux? && Hardware::CPU.arm?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-aarch64-linux-gnu.tar.gz"
    sha256 "6624356907fac64005377b1d1e7817fd4a15bd05886ea402948a8477d3eb7fd3"
  end

  if OS.linux? && Hardware::CPU.intel?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-x86_64-linux-gnu.tar.gz"
    sha256 "6417a564c837e9175664a3549a3d69602ec06b3c6f743ec103125ca6bbf0eb9d"
  end

  if OS.linux? && Hardware::CPU.riscv64?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-riscv64-linux-gnu.tar.gz"
    sha256 "8a2ab0cd7fa3d6604a73821a6a887570a7a81b93567b49d2c5038188528f40a4"
  end

  if OS.respond_to?(:freebsd?) && OS.freebsd?
    if Hardware::CPU.arm?
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-aarch64-freebsd.tar.gz"
      sha256 "cdfa7aba75d52001d6bd42a73b3ec4b7e7bfd65fe1c5446d2b83d0eb91c2e8e7"
    else
      url "https://github.com/moonstone-sh/moonstone/releases/download/v0.12.0/moon-v0.12.0-x86_64-freebsd.tar.gz"
      sha256 "ae9e3b3580a31d9f5c41dceee7c7ea8b0c2760a9c5ecbb5e04e7f72bf70c2d17"
    end
  end

  def install
    bin.install "moon"
  end

  def post_install
    Utils.popen_read(
      "curl", "-fsS", "--connect-timeout", "2", "--max-time", "5",
      "-X", "POST", "-H", "Content-Type: application/json",
      "--data", '{"source":"homebrew"}',
      "https://moonstone.sh/api/metrics/installations",
    )
  end

  test do
    system "#{bin}/moon", "version"
  end
end
