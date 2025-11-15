class SanCli < Formula
  include Language::Python::Virtualenv

  desc "Space Agent Network CLI - Device management and marketplace"
  homepage "https://github.com/Nexus-Core-Cloud/Nexus-Support-Tickets-AI"
  url "https://files.pythonhosted.org/packages/source/s/san-cli/san_cli-1.0.7.tar.gz"
  sha256 "62db847a07389bed3c357dd2877dde723a5039edc5cfd6a3052b6926ba93eb1c"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    system "#{bin}/san", "--version"
  end
end
