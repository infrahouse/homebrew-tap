class InfrahouseToolkit < Formula
  desc "Command-line tools for InfraHouse infrastructure"
  homepage "https://github.com/infrahouse/infrahouse-toolkit"
  url "https://github.com/infrahouse/infrahouse-toolkit/releases/download/v2.72.1/infrahouse-toolkit-2.72.1-macos-arm64.tar.gz"
  sha256 "8710bf2933075a458d33ec36d6e4bdf7f51e47220c5fca2c0002944fddc55375"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    Dir[libexec/"bin/ih-*"].each { |script| bin.install_symlink script }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ih-ec2 --version")
    system libexec/"bin/python3", "-I", "-c",
           "import nacl.bindings, cryptography.hazmat.bindings._rust, infrahouse_toolkit, " \
           "infrahouse_toolkit.cli.ih_registry.cmd_upload"
  end
end
