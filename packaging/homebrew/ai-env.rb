# Homebrew formula. Put this file in a separate GitHub repo named "homebrew-tap"
# at Formula/ai-env.rb, then users run:  brew install mohamedelhelbawyai-glitch/tap/ai-env
# Per release: tag the repo (git tag v1.0.0 && git push --tags), then fill in sha256:
#   curl -fsSL <url below> | shasum -a 256
class AiEnv < Formula
  desc "Install and maintain the AI work environment (.claude) in any project"
  homepage "https://github.com/mohamedelhelbawyai-glitch/ai_agent_base_system"
  url "https://github.com/mohamedelhelbawyai-glitch/ai_agent_base_system/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "REPLACE_WITH_SHA256_OF_THE_TARBALL"
  license :cannot_represent

  def install
    bin.install "bin/ai-env"
  end

  test do
    assert_match "ai-env", shell_output("#{bin}/ai-env --version")
  end
end
