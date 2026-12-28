class Forgehand < Formula
  desc "K9s-style TUI for GitLab and GitHub pipelines and merge requests"
  homepage "https://github.com/bearded-giant/forgehand"
  version "1.14.1"
  license "Apache-2.0"

  url "https://github.com/bearded-giant/forgehand/releases/download/v#{version}/forgehand-aarch64-apple-darwin.tar.gz"
  sha256 "98328ea7d4c20a318bebced8fce41c98818e1d20561e943a7306ca2969a9fde8"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"forgehand"
    %w[fh glmon gitlab-monitor].each { |name| bin.install_symlink libexec/"forgehand" => name }
  end

  test do
    assert_match "Error", shell_output("#{bin}/forgehand 2>&1", 1)
  end
end
