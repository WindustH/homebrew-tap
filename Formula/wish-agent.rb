class WishAgent < Formula
  desc "Self-hosted AI agent server and web app with shell tools and many model providers"
  homepage "https://github.com/WindustH/wish-core"
  version "0.2.12"
  license "MIT"

  conflicts_with "tcl-tk", because: "both install a `wish` binary"

  on_macos do
    on_arm do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.12/wish-agent-0.2.12-aarch64-apple-darwin.tar.gz"
      sha256 "2a1cdacf106a6dcceb55715a740036405303aac33c61f65d9d211bcce502578c"
    end
    on_intel do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.12/wish-agent-0.2.12-x86_64-apple-darwin.tar.gz"
      sha256 "9818db2fe94f42ed9dd3082ec47b88edee9a01402600108823a06966c8b254fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.12/wish-agent-0.2.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9ca836e1c2f679e43194d507ebdb58f0e32a780edbc0f249c196b1ebe2684db"
    end
    on_intel do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.12/wish-agent-0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7671d9c34317b293c891262486dceaecd1b9acb49590bf0224c499c8ab10a26d"
    end
  end

  def install
    # The program finds its web app beside it; bin holds a link.
    libexec.install "wish", "web"
    bin.install_symlink libexec/"wish"
    doc.install "README.md"
  end

  service do
    run [opt_bin/"wish"]
    keep_alive true
    working_dir Dir.home
    environment_variables PATH: std_service_path_env
    log_path var/"log/wish-agent.log"
    error_log_path var/"log/wish-agent.log"
  end

  test do
    assert_match "wish #{version}", shell_output("#{bin}/wish --version")
  end
end
