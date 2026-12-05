class Rweb < Formula
  desc "Web client for Rex terminal sessions, reached through Tailscale Serve or SSH"
  homepage "https://github.com/lexlapax/rweb"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lexlapax/rweb/releases/download/v0.4.1/rweb-0.4.1-macos-arm64.tar.gz"
      sha256 "dfe3868c8f07c5597a0edc091c2a72fa269d18105621b5d64315abd74cc79898"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/lexlapax/rweb/releases/download/v0.4.1/rweb-0.4.1-linux-x86_64.tar.gz"
      sha256 "9683a8566d243473b6ddadfe42b8f52d1b6440bed6c506b805241462a578c8ed"
    end
  end

  def install
    bin.install "rweb"
    # The notices of the code in the binary, and the docs where README.md links to them.
    doc.install "README.md", "CHANGELOG.md", "SECURITY.md", "THIRD-PARTY-NOTICES.md"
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
