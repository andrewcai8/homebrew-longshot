class Longshot < Formula
  include Language::Python::Virtualenv

  desc "Massively parallel autonomous coding orchestrator"
  homepage "https://github.com/andrewcai8/longshot"
  url "https://github.com/andrewcai8/longshot/releases/download/v0.1.0/longshot-0.1.0.tar.gz"
  sha256 "fb2d18bba2add3bfc148bcd44399d25f23b2971a2eacd224bfa2925863750e29"
  license "MIT"

  depends_on "python@3.12"
  depends_on "node"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "longshot", shell_output("#{bin}/longshot --version")
  end
end
