class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261222.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.2/dsh-tui-0.3.0-rc.4-20261222.2-macos-arm64.tar.gz"
      sha256 "176b6b03b6524f4a7eefdd0660b4861a460ec6e7b0b1d53e653ffa52902b39b7"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.2/dsh-tui-0.3.0-rc.4-20261222.2-macos-x64.tar.gz"
      sha256 "fdb799992e329b909c785ba42cb1a81ab4cb5869e05962008d67d91d2cbf8e8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.2/dsh-tui-0.3.0-rc.4-20261222.2-linux-arm64.tar.gz"
      sha256 "13deb8a06a6526f66312cffb3d936b4a454b980228280ab063d7e444232c74e1"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261222.2/dsh-tui-0.3.0-rc.4-20261222.2-linux-x64.tar.gz"
      sha256 "31f203a586df32c13268fefbd2925fdb052d786c31daf29ddcb55b7c6bcbb8f1"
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
