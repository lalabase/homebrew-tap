# Written by scripts/update for every release. Change it there.
class Lalabase < Formula
  desc "Tickets, messages and meetings from Lalabase in your terminal"
  homepage "https://github.com/lalabase/lalabase-cli"
  # Named although newer Homebrews read it from the address: older ones read
  # "64" from arm64 there, and would never see an upgrade.
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lalabase/lalabase-cli/releases/download/v0.1.0/lalabase_v0.1.0_darwin_arm64.tar.gz"
      sha256 "b79ec5773fb6ce571d624a7be3078aaf80771037c867de12797be569b8b1cf4c"
    end
    on_intel do
      url "https://github.com/lalabase/lalabase-cli/releases/download/v0.1.0/lalabase_v0.1.0_darwin_amd64.tar.gz"
      sha256 "72fcda7c2ada48aed9890300acebe87ffdcae8fd2910e30cdbd78ff24cdc42eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lalabase/lalabase-cli/releases/download/v0.1.0/lalabase_v0.1.0_linux_arm64.tar.gz"
      sha256 "8ba519459a679f4afce16777d5856e62ec68e0833ba7d35b79b19cfcea2a1058"
    end
    on_intel do
      url "https://github.com/lalabase/lalabase-cli/releases/download/v0.1.0/lalabase_v0.1.0_linux_amd64.tar.gz"
      sha256 "9426ffeedba06fc6499a11b45135015ccc70eb3874c371d1c4f8de81346677be"
    end
  end

  def install
    bin.install "lalabase"
    prefix.install "THIRD_PARTY_LICENSES"
  end

  def caveats
    <<~EOS
      End the Claude Code sessions you started with x before you upgrade:
      an upgrade moves the program, and they show an error after every answer.
    EOS
  end

  test do
    assert_equal "lalabase v#{version}\n", shell_output("#{bin}/lalabase version")
  end
end
