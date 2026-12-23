class Qualgent < Formula
  desc "QualGent CLI: build and sign mobile apps"
  homepage "https://cli.qualgent.ai"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://cli.qualgent.ai/v0.2.0/qg-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "493ba9777086aeb254d31b3de2e34b6c71dcf5724c2a5f16813a5f19c51037e9"
    end
    on_intel do
      url "https://cli.qualgent.ai/v0.2.0/qg-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6743cdd49901e307276eb988c96015c3678be4eb959d6eb53385fe895861450"
    end
  end

  on_linux do
    on_arm do
      url "https://cli.qualgent.ai/v0.2.0/qg-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21f650b387d20f923180524d08145b933e8e6746cebb1d74c3f5acfbd6044209"
    end
    on_intel do
      url "https://cli.qualgent.ai/v0.2.0/qg-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b30afa8c044b4bdc7245655a18fbe8166bf9704008b3095be307709ec8d8a823"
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
