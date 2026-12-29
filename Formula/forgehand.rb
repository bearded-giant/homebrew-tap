class Forgehand < Formula
  desc "K9s-style TUI for GitLab and GitHub pipelines and merge requests"
  homepage "https://github.com/bearded-giant/forgehand"
  version "1.15.0"
  license "Apache-2.0"

  url "https://github.com/bearded-giant/forgehand/releases/download/v#{version}/forgehand-aarch64-apple-darwin.tar.gz"
  sha256 "a6ef6920ae803376e4bd4c3ebad73a6a670530a4f5707c82123da8f5fe8f5f82"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"forgehand"
    bin.install_symlink libexec/"forgehand" => "fh"
  end

  test do
    assert_match "Error", shell_output("#{bin}/forgehand 2>&1", 1)
  end
end
