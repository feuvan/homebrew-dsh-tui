class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261222.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.3/dsh-tui-0.3.0-rc.4-20261222.3-macos-arm64.tar.gz"
      sha256 "ecce604c7b97fcc9dec038137adeac77ca342ecfc343c9711cb2f4a92db3fee0"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.3/dsh-tui-0.3.0-rc.4-20261222.3-macos-x64.tar.gz"
      sha256 "a501a21c5af8590d20ab896e06d16fb4a6d9a20cbc13882474d7df8695376a82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.3/dsh-tui-0.3.0-rc.4-20261222.3-linux-arm64.tar.gz"
      sha256 "297758a0ca66223220a16f3f456c750eecd5e870ece8a329be3e5030bc5d7291"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.3/dsh-tui-0.3.0-rc.4-20261222.3-linux-x64.tar.gz"
      sha256 "ea923b9f8855b79738904302d33ffaeaa76fdc1409e8a1a0c6af8e39494e8cda"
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
