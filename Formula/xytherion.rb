class Xytherion < Formula
  desc "Local-first server monitoring agent — no cloud, no account"
  homepage "https://github.com/OpenDojoSystems0/xytherion-core"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OpenDojoSystems0/xytherion-core/releases/download/v#{version}/xytherion-darwin-arm64"
      sha256 "0665fa08242d443eb5da449d606501d08bc58eca84489320becbdda04124990d"
    end
    on_intel do
      url "https://github.com/OpenDojoSystems0/xytherion-core/releases/download/v#{version}/xytherion-darwin-amd64"
      sha256 "f179cc8823f9a0a4c57a861a936152cef880aaf1de0074081107d0c633bc2b94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenDojoSystems0/xytherion-core/releases/download/v#{version}/xytherion-linux-arm64"
      sha256 "a6a561f26dadd97acd95646959b37bbcc86b8d2428977388b22f630e6bfacf55"
    end
    on_intel do
      url "https://github.com/OpenDojoSystems0/xytherion-core/releases/download/v#{version}/xytherion-linux-amd64"
      sha256 "3a5e0cd23632813d64629796f558f738e2636820ecc6e69fae81a57b59043305"
    end
  end

  def install
    bin.install Dir["xytherion-*"].first => "xytherion"
  end

  service do
    run [opt_bin/"xytherion", "--port", "9001"]
    keep_alive true
    log_path var/"log/xytherion.log"
    error_log_path var/"log/xytherion.log"
  end

  test do
    system "#{bin}/xytherion", "--version"
  end
end
