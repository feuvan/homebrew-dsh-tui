class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.4.0-alpha.1-20261224.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.1/dsh-tui-0.4.0-alpha.1-20261224.1-macos-arm64.tar.gz"
      sha256 "7516c3baed488a764293e3b89eb9ee6cb495ff2894bdcd98ec3e7a61672c51ce"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.1/dsh-tui-0.4.0-alpha.1-20261224.1-macos-x64.tar.gz"
      sha256 "e5d71c6e8c08c312090095301488cd1bf96d22bfb248d1b431c940785e15d278"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.1/dsh-tui-0.4.0-alpha.1-20261224.1-linux-arm64.tar.gz"
      sha256 "83d6f70f6af2f0f27c54db04843bfa6e969d7b209dacd2bfc7629b54ca7a8ffd"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.4.0-alpha.1-20261224.1/dsh-tui-0.4.0-alpha.1-20261224.1-linux-x64.tar.gz"
      sha256 "acd2b5732ed825b48eeff71efa336066cbf369de277721dd693a8c6c84f5a22e"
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
