class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.1-20261214.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.2/dsh-tui-0.3.0-rc.1-20261214.2-macos-arm64.tar.gz"
      sha256 "f226c7b72bfd93313a1f4341ed14a8b733eb733a608b07c52641f00fa7296454"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.2/dsh-tui-0.3.0-rc.1-20261214.2-macos-x64.tar.gz"
      sha256 "0065dbc18a1464f1d261ca62093c6e9083388e51aab386df66280cefe12ba9f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.2/dsh-tui-0.3.0-rc.1-20261214.2-linux-arm64.tar.gz"
      sha256 "628d35728f818f5256f3ba493300f952250680d56d792a87772d1c3007c2c444"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.2/dsh-tui-0.3.0-rc.1-20261214.2-linux-x64.tar.gz"
      sha256 "85c5182b63a7584d290e4a4c0a238349669c7dafb0dcf9b2748d4c0ebadfcba4"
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
