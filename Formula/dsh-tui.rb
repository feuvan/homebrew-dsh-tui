class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.2-20261214.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261214.1/dsh-tui-0.3.0-rc.2-20261214.1-macos-arm64.tar.gz"
      sha256 "ccf2cda6d9240083100039e99755905db4b2fbfffbdab7c2a2362368b2b6c4e3"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261214.1/dsh-tui-0.3.0-rc.2-20261214.1-macos-x64.tar.gz"
      sha256 "7ef4348221bb754602bd6ca7bf832484126ed8850c9e7c5efd3de1b078b2d302"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261214.1/dsh-tui-0.3.0-rc.2-20261214.1-linux-arm64.tar.gz"
      sha256 "3d275ffb0157577493f1b9edff9c402ad95e3cd6b0e8683b125734337b4cacf9"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261214.1/dsh-tui-0.3.0-rc.2-20261214.1-linux-x64.tar.gz"
      sha256 "95650a3a4d854ec87a18a37fa8e9bb005b72de30ad387dac6b290ce4a44ffa70"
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
