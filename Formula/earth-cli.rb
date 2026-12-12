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
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.6.1/earth-cli_0.6.1_darwin_arm64.tar.gz"
      sha256 "004b65b7588f3f54ddf241c53fd3a8eba5278fcda7971aed07218ee325dfe4b7"
    end

    on_intel do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.6.1/earth-cli_0.6.1_darwin_amd64.tar.gz"
      sha256 "fb8a6e973d1de8d466f51dd616f5efa3b2ca2cbe27c56ac0326c150501a89589"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.6.1/earth-cli_0.6.1_linux_arm64.tar.gz"
      sha256 "ed6aee23fcfe0d87627c36625d55c7ebe1f6c228d7c58e343a0473ba35798b92"
    end

    on_intel do
      url "https://github.com/oscarhugopaz/earth-cli/releases/download/v0.6.1/earth-cli_0.6.1_linux_amd64.tar.gz"
      sha256 "945393e542f0554cf859831b498a883864135af476aa725c23144d840ef52f06"
    end
  end

  def install
    bin.install "earth"
    generate_completions_from_executable(bin/"earth", "completion")
  end

  post_install_steps do
    run "earth", args:         ["skill", "install", "--global", "--all", "--force"],
                 must_succeed: false
  end

  def caveats
    <<~EOS
      The Earth agent skill was installed globally (~/.agents, ~/.claude,
      ~/.hermes). Refresh it any time with:
        earth skill install --global --all --force
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earth version")
    assert_match "copernicus", shell_output("#{bin}/earth providers")
  end
end
