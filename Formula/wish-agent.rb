class WishAgent < Formula
  desc "Self-hosted AI agent server and web app with shell tools and many model providers"
  homepage "https://github.com/WindustH/wish-app"
  version "0.3.2"
  license "MIT"

  conflicts_with "tcl-tk", because: "both install a `wish` binary"

  on_macos do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.2/wish-agent-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "be67decfb7828e4c5412a478253a8c0bf0e56fbc06a71b4da1bbe5b6cfbaa98e"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.2/wish-agent-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "08347357d29e4906c636fb6b9e50402c08c136a23f6631d7f34d4889aa1338ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.2/wish-agent-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afecde6bfd3818926436843aeac7f66d177011a0cad6c584ea6801d80acefb66"
    end
    on_intel do
      url "https://github.com/WindustH/wish-app/releases/download/v0.3.2/wish-agent-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcbd6f6e095fefdfb11cac3e44cb7173bb7d449daa3b53b5b84e4f3ce592f5d3"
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
