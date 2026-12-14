class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.2-20261215.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261215.1/dsh-tui-0.3.0-rc.2-20261215.1-macos-arm64.tar.gz"
      sha256 "3daee9c22acadd8e85cbf967d8fd9dbdd60843b48bb161c67fd94621c2603df5"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261215.1/dsh-tui-0.3.0-rc.2-20261215.1-macos-x64.tar.gz"
      sha256 "12c4fb1672a82944a370397b5926fcf99a8d14c01860aa2d053d261628613853"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261215.1/dsh-tui-0.3.0-rc.2-20261215.1-linux-arm64.tar.gz"
      sha256 "59ffe524724be53f3b9bf0c80456b4bd7cffd88023c6374a3260e27b4cee4b7e"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261215.1/dsh-tui-0.3.0-rc.2-20261215.1-linux-x64.tar.gz"
      sha256 "a3ff903706096e682cfe6d601a7d5ffbcaa198b1b8824397d9f3e9e55dc474fb"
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
