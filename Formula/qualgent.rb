class Qualgent < Formula
  desc "QualGent CLI: build and sign mobile apps"
  homepage "https://cli.qualgent.ai"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://cli.qualgent.ai/v0.1.0/qg-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6061750dd79f87de11e021aaa593ead45278e6b83b1888e705e5717c9471bc0e"
    end
    on_intel do
      url "https://cli.qualgent.ai/v0.1.0/qg-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e10ac3e97121b2e7a3551883975cb5352976c193da2d4575112522fcff580a7"
    end
  end

  on_linux do
    on_arm do
      url "https://cli.qualgent.ai/v0.1.0/qg-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e73f23ca908541f730f86fe317e21b57b6816a9cd1266e2165b3dcfae4a51a53"
    end
    on_intel do
      url "https://cli.qualgent.ai/v0.1.0/qg-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "990358f27cd61747ebf0c1a792451ef5934e1a9645ca002d1cdb8845d8571d0e"
    end
  end

  def install
    bin.install "qg"
    bin.install "qualgent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qg --version")
  end
end
