# typed: strict
# frozen_string_literal: true

# Installs the release binary of go-docs-mcp from GitHub. The server calls
# poppler, tesseract and pandoc at run time, so they come as dependencies.
class GoDocsMcp < Formula
  desc "MCP server that serves local documents (PDF, Office, EPUB, text, images) to LLMs"
  homepage "https://github.com/drolosoft/go-docs-mcp"
  version "1.5.1"
  license "MIT"

  depends_on "pandoc"
  depends_on "poppler"
  depends_on "tesseract"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/drolosoft/go-docs-mcp/releases/download/v1.5.1/go-docs-mcp_1.5.1_darwin_arm64.tar.gz"
      sha256 "13e1d5226a8242e0299fb1c0001d84311c883562c308e3158dca6a26c3db4d64"
    else
      url "https://github.com/drolosoft/go-docs-mcp/releases/download/v1.5.1/go-docs-mcp_1.5.1_darwin_amd64.tar.gz"
      sha256 "47a3bda3b772bd42ec100b76a464382aa91800a079d1628d9a47d6839df7c76e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/drolosoft/go-docs-mcp/releases/download/v1.5.1/go-docs-mcp_1.5.1_linux_arm64.tar.gz"
      sha256 "8ee71ac48035b28f482cc5b23fbace873df8b296a86c8b6efa2d453867493d5c"
    else
      url "https://github.com/drolosoft/go-docs-mcp/releases/download/v1.5.1/go-docs-mcp_1.5.1_linux_amd64.tar.gz"
      sha256 "c55d02eaf2bb08875bf7e66acc923c1c188cb5d1d04b50839f9bd17fe859634b"
    end
  end

  def install
    bin.install "go-docs-mcp"
  end

  # The binary has no --version flag: it speaks MCP over stdio, so the test
  # sends an initialize request and checks the server name and version.
  test do
    request = <<~JSON
      {"jsonrpc":"2.0","id":1,"method":"initialize",
       "params":{"protocolVersion":"2025-03-26","capabilities":{},
                 "clientInfo":{"name":"brew","version":"0"}}}
    JSON
    output = pipe_output("#{bin}/go-docs-mcp", "#{request.delete("\n")}\n", 0)
    assert_match '"name":"go-docs-mcp"', output
    assert_match '"version":"1.5.1"', output
  end
end
