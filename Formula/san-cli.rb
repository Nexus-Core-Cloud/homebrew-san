class SanCli < Formula
  desc "SPACE Agent Neuron CLI - AI Infrastructure Management"
  homepage "https://nexuscore.cloud/san-cli"
  url "file:///home/kai/deployments/Nexus-Support-Tickets-AI/neuron-cli/dist/neuron-cli-0.1.0.tar.gz"
  sha256 "5a8d4225f3872f200ff41842032c64c231c048df5a45acd71d9b788c0456a5d4"
  license "Commercial"
  version "1.0.0"

  depends_on "python@3.12"

  def install
    # Install Python package
    system "pip3.12", "install", "--prefix=#{prefix}", "."
    
    # Create wrapper scripts
    bin.install_symlink "#{prefix}/bin/neuron-cli" => "san-cli"
  end

  def caveats
    <<~EOS
      🎉 SAN CLI installed successfully!
      
      ⚠️  IMPORTANT: You must login before using:
      
        san-cli login
      
      Get your install token from: https://nexuscore.cloud/devices/new
      
      Then run:
        san-cli install    # Install SPACE Agent and services
        san-cli status     # Check status
      
      For help:
        san-cli --help
      
      Commands:
        san-cli login                    # Login with install token
        san-cli install                  # Install all services
        san-cli status                   # Check service status
        san-cli ollama list              # List AI models
        san-cli marketplace list         # Browse packages
        san-cli telemetry status         # Check telemetry
        san-cli doctor                   # Run diagnostics
    EOS
  end

  test do
    system "#{bin}/san-cli", "--version"
  end
end
