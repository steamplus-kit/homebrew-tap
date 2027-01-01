class Steamplus < Formula
  desc "SteamPlus CLI: query Steam prices, historical lows, deals, library and achievements"
  homepage "https://github.com/steamplus-kit/steamplus"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/steamplus-kit/steamplus/releases/download/v0.1.0/steamplus_0.1.0_darwin_arm64.tar.gz"
      sha256 "5052fb4a1963287cc3d88014ccabdeab7c20bcb42d8e35a4cdd1f84141d614ad"
    end
    on_intel do
      url "https://github.com/steamplus-kit/steamplus/releases/download/v0.1.0/steamplus_0.1.0_darwin_amd64.tar.gz"
      sha256 "0a3598fb59269c74de732af1f1cc71e8065393bd286724405a07656115f13764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/steamplus-kit/steamplus/releases/download/v0.1.0/steamplus_0.1.0_linux_arm64.tar.gz"
      sha256 "8f550d34f50f9d43b9b40b09f402be4e87b6bea7f60b5558f7e48aa3c28163f7"
    end
    on_intel do
      url "https://github.com/steamplus-kit/steamplus/releases/download/v0.1.0/steamplus_0.1.0_linux_amd64.tar.gz"
      sha256 "1006f3afe518ac3ffd668b315e61d3fb902091115e9b5ed7cf89926118751d36"
    end
  end

  def install
    bin.install "steamplus"
  end

  test do
    assert_match "steamplus version 0.1.0", shell_output("#{bin}/steamplus --version")
  end
end
