class EarthCli < Formula
  desc "Developer-friendly CLI for programmable Earth observation"
  homepage "https://github.com/oscarhugopaz/earth-cli"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.7.0/earth-cli_0.7.0_darwin_arm64.tar.gz"
      sha256 "f3748da4887a865bce9336440f43b6a5bb27361892b4ea651ff51676619afe02"
    end

    on_intel do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.7.0/earth-cli_0.7.0_darwin_amd64.tar.gz"
      sha256 "c7395c140447638aa6511d9238d00e336cc2c3f6ea425c3877c20eadad079fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.7.0/earth-cli_0.7.0_linux_arm64.tar.gz"
      sha256 "4d357afcd4f6b1b62fa2f8524bed0290c07f667ece9b367583c4fc592e6a42d9"
    end

    on_intel do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.7.0/earth-cli_0.7.0_linux_amd64.tar.gz"
      sha256 "91a4171b8482c42e939dd854c3835292846d35c0b5cbb41740f4e123b5fdfa75"
    end
  end

  def install
    bin.install "earth"
    generate_completions_from_executable(bin/"earth", "completion")
  end

  post_install_steps do
    run "earth", args:         ["skill", "install", "--force"],
                 must_succeed: false
  end

  def caveats
    <<~EOS
      The Earth agent skill was installed globally (~/.agents/skills/earth).
      Refresh it any time with:
        earth skill install --force
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earth version")
    assert_match "copernicus", shell_output("#{bin}/earth providers")
  end
end
