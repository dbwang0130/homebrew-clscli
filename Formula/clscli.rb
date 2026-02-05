# typed: false
# frozen_string_literal: true

class Clscli < Formula
  desc "CLI for Tencent Cloud CLS (Cloud Log Service)"
  homepage "https://github.com/dbwang0130/clscli"
  url "https://github.com/dbwang0130/clscli/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "" # run after tagging: curl -sL https://github.com/clscli/clscli/archive/refs/tags/v1.0.0.tar.gz | shasum -a 256
  license ""

  head "https://github.com/dbwang0130/clscli.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    assert_match "Retrieve and analyze CLS logs", shell_output("#{bin}/clscli --help", 2)
  end
end
