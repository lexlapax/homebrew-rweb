class Rweb < Formula
  desc "Web client for Rex terminal sessions, reached through Tailscale Serve or SSH"
  homepage "https://github.com/lexlapax/rweb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lexlapax/rweb/releases/download/v0.3.1/rweb-0.3.1-macos-arm64.tar.gz"
      sha256 "2d284e639b09bd108841926fce23fac0b5d2199cbc6c3a459070736c4087e4b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lexlapax/rweb/releases/download/v0.3.1/rweb-0.3.1-linux-x86_64.tar.gz"
      sha256 "88399ef9da4f5d636277f7d59505b6eee1597b09be82d0acc44ccdfc2f85bb19"
    end
  end

  def install
    bin.install "rweb"
    # The notices of the code in the binary, and the docs where README.md links to them.
    doc.install "README.md", "CHANGELOG.md", "THIRD-PARTY-NOTICES.md"
    (doc/"docs").install "docs/user-guide.md", "docs/architecture.md"
  end

  service do
    run [opt_bin/"rweb", "tailscale"]
    keep_alive true
    log_path var/"log/rweb.log"
    error_log_path var/"log/rweb.log"
  end

  def caveats
    <<~EOS
      Run `rweb tailscale` once in a terminal: it makes its files and prints the
      `tailscale serve` line to run once, and the address to open. Stop it with Ctrl-C, then
      `brew services start rweb` keeps it running. `rweb doctor` checks the setup.
      For an SSH tunnel instead, run `rweb ssh` (the user guide has a service for it).
    EOS
  end

  test do
    assert_match "rweb #{version}", shell_output("#{bin}/rweb --version")
  end
end
