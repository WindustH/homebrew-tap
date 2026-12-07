class WishAgent < Formula
  desc "Self-hosted AI agent server and web app with shell tools and many model providers"
  homepage "https://github.com/WindustH/wish-core"
  version "0.2.13"
  license "MIT"

  conflicts_with "tcl-tk", because: "both install a `wish` binary"

  on_macos do
    on_arm do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.13/wish-agent-0.2.13-aarch64-apple-darwin.tar.gz"
      sha256 "05495509ad4328eb882d3cddeb69328676587c329d39349e125dbaa5fe62f32e"
    end
    on_intel do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.13/wish-agent-0.2.13-x86_64-apple-darwin.tar.gz"
      sha256 "bd69d05f20b5a6fd9c1dcc014ae6bd50a0675afa138c6a28a530ec3b0e57d168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.13/wish-agent-0.2.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9621967f39010eaaed97ba0c88fcdee64893ca20a3fda3cf5569e351afeca0f"
    end
    on_intel do
      url "https://github.com/WindustH/wish-core/releases/download/v0.2.13/wish-agent-0.2.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35f6b69361d3ca25cdbfe5112519c5ac6769c733da4d5e156b81fe83d56d7a6b"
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
