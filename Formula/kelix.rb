class Kelix < Formula
  desc "Meta-agent runtime for orchestrating subagents through shell execution"
  homepage "https://github.com/keli/kelix"
  version "v0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/keli/kelix/releases/download/#{version}/kelix-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_ARM64_TARBALL_SHA256"
    end

    on_intel do
      url "https://github.com/keli/kelix/releases/download/#{version}/kelix-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_X86_64_TARBALL_SHA256"
    end
  end

  def install
    bin.install "bin/kelix", "bin/kelix-orchestrator", "bin/kelix-worker", "bin/weave"

    pkgshare.install "README.md" if File.exist?("README.md")
    pkgshare.install "docs" if Dir.exist?("docs")
    pkgshare.install "examples" if Dir.exist?("examples")
    pkgshare.install "prompts" if Dir.exist?("prompts")
  end

  test do
    assert_match "kelix", shell_output("#{bin}/kelix --help")
  end
end
