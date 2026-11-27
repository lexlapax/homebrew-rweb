class Rweb < Formula
  desc "Web client for Rex terminal sessions, reached through Tailscale Serve or SSH"
  homepage "https://github.com/lexlapax/rweb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lexlapax/rweb/releases/download/v0.2.0/rweb-0.2.0-macos-arm64.tar.gz"
      sha256 "f992b849c172f854ae53023b79683c3c0763777478e12597b92a3a9f907f5ab0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lexlapax/rweb/releases/download/v0.2.0/rweb-0.2.0-linux-x86_64.tar.gz"
      sha256 "6c07756d32edfb13d8a8f1f8d0ea73d82a58ac1681a04fe2292f51cf8c6f6a27"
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
      `brew services start rweb` keeps it running.
      For an SSH tunnel instead, run `rweb ssh` (the user guide has a service for it).
    EOS
  end

  test do
    assert_match "rweb #{version}", shell_output("#{bin}/rweb --version")
  end
end
