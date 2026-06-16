class Adderall < Formula
  desc "Keep your Mac awake, even with the lid closed"
  homepage "https://github.com/Carlos-err406/adderall"
  url "https://github.com/Carlos-err406/adderall/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "634039844739aaaee77053ca154576cdd1e153eaef17687420d45fd5128ccc81"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/adderall"
    # Bake the installed binary path into the SwiftBar plugin, then bundle integrations.
    inreplace "integrations/swiftbar/adderall.5s.sh", "__ADDERALL_BIN__", "#{opt_bin}/adderall"
    pkgshare.install "integrations"
  end

  def caveats
    <<~EOS
      Enable passwordless lid-closed toggling (one time):
        adderall setup

      Menu bar (SwiftBar) — copy the plugin into your SwiftBar plugin folder:
        cp #{opt_pkgshare}/integrations/swiftbar/adderall.5s.sh ~/.config/swiftbar/

      Shell prompt, status line, and Raycast integrations:
        https://github.com/Carlos-err406/adderall#integrations
    EOS
  end

  test do
    assert_match "keep your Mac awake", shell_output("#{bin}/adderall help")
  end
end
