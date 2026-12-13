class WishAgent < Formula
  desc "Self-hosted AI agent server and web app with shell tools and many model providers"
  homepage "https://github.com/WindustH/wish-app"
  version "0.3.1"
  license "MIT"

  conflicts_with "tcl-tk", because: "both install a `wish` binary"

  on_macos do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.1/wish-agent-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "a7774e9a36755db659615c3c6330061ffb6e14d0fb49a3eddaab98a5c2510ef5"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.1/wish-agent-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "f9e48e749526761efeef1de05a45ab792ef413c8fc89a382dc1a4e8ca66f0602"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.1/wish-agent-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80698702551313c9bf60baf03be488bf515612f537b4b9d04924a913e6c7e437"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.1/wish-agent-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21dab7e0f71bb276b918b94a3b317427215a8e7afe249dcbcf1db6eaf8ed58ff"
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
