class Rweb < Formula
  desc "Web client for Rex terminal sessions, reached through Tailscale Serve or SSH"
  homepage "https://github.com/lexlapax/rweb"
  # Archives exist for macOS on Apple silicon and Linux on x86-64. Homebrew loads a formula for every
  # platform when it taps it, so every platform has a URL, and `depends_on arch:` refuses the others.
  url "https://github.com/lexlapax/rweb/releases/download/v0.6.0/rweb-0.6.0-macos-arm64.tar.gz"
  sha256 "adb5367fef9a0de1553171d79426961907380e5cd2c06d72f6d82070d874056c"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/lexlapax/rweb/releases/download/v0.6.0/rweb-0.6.0-linux-x86_64.tar.gz"
      sha256 "c37be9766a8c5dbadaa55a0540b028536a8a26406c3883db6386521dcdc69d6b"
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
