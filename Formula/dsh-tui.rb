class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261222.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.1/dsh-tui-0.3.0-rc.4-20261222.1-macos-arm64.tar.gz"
      sha256 "756010f399e7b0e574207e7683d9a18b49cf388b461581000890313f7cc12399"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.1/dsh-tui-0.3.0-rc.4-20261222.1-macos-x64.tar.gz"
      sha256 "f276a1a8efd04ef52da5b4aca7db32694f43fc91bc58a0b6abc0bad4ec18a8ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.1/dsh-tui-0.3.0-rc.4-20261222.1-linux-arm64.tar.gz"
      sha256 "e041ccc1ac3952ee08e5cf7c1cb39221c74c393525fca66fc9e208a8a1c088cd"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.1/dsh-tui-0.3.0-rc.4-20261222.1-linux-x64.tar.gz"
      sha256 "b4fe5aa574b2f0a10fb7d14a893c64c23f366f5ef51ece30c3ef4e9298f1fbe7"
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
