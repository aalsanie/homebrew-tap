class Distroplane < Formula
  desc "Distribute verified release artifacts to registries and package managers"
  homepage "https://github.com/aalsanie/distroplane"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aalsanie/distroplane/releases/download/v1.0.0/distroplane_1.0.0_darwin_arm64.tar.gz"
      sha256 "5a32560375482fe62fee8247965ee12fcd7a440534041240e327e86e40d6ddea"
    end
    on_intel do
      url "https://github.com/aalsanie/distroplane/releases/download/v1.0.0/distroplane_1.0.0_darwin_amd64.tar.gz"
      sha256 "0998d128a4612ea9f26706d8e4bdef7e60367744727d5fb5d739849a7790e2f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aalsanie/distroplane/releases/download/v1.0.0/distroplane_1.0.0_linux_arm64.tar.gz"
      sha256 "11b9c092d99ffcdaee6a0f89e848e7e85d8cda6798d76a9d73531a84b30a3cf4"
    end
    on_intel do
      url "https://github.com/aalsanie/distroplane/releases/download/v1.0.0/distroplane_1.0.0_linux_amd64.tar.gz"
      sha256 "e7e2fecaed4303c8f820c2c44b24be0bbd073bf65cb6c889ddcea8909c3e311f"
    end
  end

  def install
    bin.install "bin/distroplane"
    libexec.install Dir["libexec/distroplane-provider-*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/distroplane version")
    %w[homebrew npm sdkman winget].each do |provider|
      file = libexec/"distroplane-provider-#{provider}"
      assert_path_exists file
      assert_predicate file, :executable?
    end
  end
end
