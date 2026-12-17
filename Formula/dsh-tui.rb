class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.3-20261217.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.3-20261217.1/dsh-tui-0.3.0-rc.3-20261217.1-macos-arm64.tar.gz"
      sha256 "50b29cf353587d6e81fa7b98787cf86d79a864df7bd18898f2f79346db5cacde"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.3-20261217.1/dsh-tui-0.3.0-rc.3-20261217.1-macos-x64.tar.gz"
      sha256 "e2d8a4a80f96c5fe14801665bc5204ea3c3d9abeff39a7061c5a017469d9227f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.3-20261217.1/dsh-tui-0.3.0-rc.3-20261217.1-linux-arm64.tar.gz"
      sha256 "67f839144625f2d45e264f64565872203fc40dd7c491885ed37d60b951cb5022"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.3-20261217.1/dsh-tui-0.3.0-rc.3-20261217.1-linux-x64.tar.gz"
      sha256 "a82faf1909f51fa60a3084f1b1615612ba81869de1488c33675c9c1a70d9a23a"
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
