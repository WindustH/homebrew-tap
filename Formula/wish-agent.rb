class WishAgent < Formula
  desc "Self-hosted AI agent server and web app with shell tools and many model providers"
  homepage "https://github.com/WindustH/wish-app"
  version "0.3.3"
  license "MIT"

  conflicts_with "tcl-tk", because: "both install a `wish` binary"

  on_macos do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.3/wish-agent-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "6eabd876a632c7d5469a3fa47090a2c192722afddefc305a62c285f99f01b44e"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.3/wish-agent-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "e16bc7c90ca0b4fbfaa468755b6daa8f58100d570c78d79e35a1ca44bc848463"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.3/wish-agent-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f14c4df4006f8e4bc37e70d69305716ae6132fe0690eb75eefa93cc33c9f35ff"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.3/wish-agent-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4304bd82b56e15eb4cb7162c522d145d969ddea9c350bab07c23553ce8a1e45d"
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
