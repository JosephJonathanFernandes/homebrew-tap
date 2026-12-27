class Devclean < Formula
  desc "Filesystem-first storage auditor and transactional cleanup engine"
  homepage "https://github.com/JosephJonathanFernandes/DevClean"
  version "1.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/JosephJonathanFernandes/DevClean/releases/download/v1.2.0/devclean-1.2.0-macos-arm64.tar.gz"
    sha256 "cb504e281371cc2d63f34b0d54a084a5b7262b91412b695488467cf26067b629"
  end

  on_linux do
    url "https://github.com/JosephJonathanFernandes/DevClean/releases/download/v1.2.0/devclean-1.2.0-linux-x64.tar.gz"
    sha256 "5fa4324d1e1ad442e30ba87e74318131fd5954ea5a9c209987d76a5244afcea9"
  end

  def install
    bin.install "devclean"
  end

  test do
    system "#{bin}/devclean", "version"
  end
end
