class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.4.0-alpha.1-20261224.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.2/dsh-tui-0.4.0-alpha.1-20261224.2-macos-arm64.tar.gz"
      sha256 "dbf034f67fca9fd8ea192f6f6e26d62da9ec2261581c7672f9ce0186e37dba8f"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.2/dsh-tui-0.4.0-alpha.1-20261224.2-macos-x64.tar.gz"
      sha256 "a992aa86e0fd5cffe33fad150cfa15e18de104349c9c5f6afa5063a24f79c601"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.2/dsh-tui-0.4.0-alpha.1-20261224.2-linux-arm64.tar.gz"
      sha256 "ee7b8ba8f14dd18004c455e926fc616be80d6a5bbb56c89daf825c2f6ead1e9d"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.2/dsh-tui-0.4.0-alpha.1-20261224.2-linux-x64.tar.gz"
      sha256 "055f8d524e961c469faba97c04a9f395fea1120a8eb7ec2487e126ef7b45c1a7"
    end
  end

  def install
    libexec.install Dir["*"]
    (bin/"dsh-tui").write <<~SH
      #!/bin/sh
      root="#{libexec}"
      case "${1-}" in
        plugin)
          shift
          has_profile=0
          for argument in "$@"; do
            case "$argument" in
              --profile|--profile=*) has_profile=1 ;;
            esac
          done
          if [ "$has_profile" -eq 0 ]; then
            set -- --profile tui "$@"
          fi
          exec "$root/dsh-tui" plugin "$@"
          ;;
      esac
      exec "$root/dsh-tui" tui "$@"
    SH
    chmod 0755, bin/"dsh-tui"
  end

  def caveats
    <<~EOS
      This installs `dsh-tui`, not `dsh`; a Desktop-installed `dsh` command is
      left untouched. The TUI uses the shared ~/.dsh home and its own
      ~/.dsh/profiles/tui profile.
    EOS
  end

  test do
    assert_match "Usage: dsh", shell_output("#{bin}/dsh-tui --help")
    assert_match "Usage: dsh plugin", shell_output("#{bin}/dsh-tui plugin --help")
  end
end
