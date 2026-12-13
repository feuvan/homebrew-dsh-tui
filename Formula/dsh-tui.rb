class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.1-20261214.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.1/dsh-tui-0.3.0-rc.1-20261214.1-macos-arm64.tar.gz"
      sha256 "b6a5963817a38c885d9714777e540dc44e9472f62f4e2df1de64498a74a0035b"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.1/dsh-tui-0.3.0-rc.1-20261214.1-macos-x64.tar.gz"
      sha256 "0109ed71f6481cf2426c8c67ebd7b1a1759687b1667eada274d21e503750a8a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.1/dsh-tui-0.3.0-rc.1-20261214.1-linux-arm64.tar.gz"
      sha256 "97083944d40c38089e3bfda8a5ecf7ac26be4224b36b69a328abe43040a06c50"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.1-20261214.1/dsh-tui-0.3.0-rc.1-20261214.1-linux-x64.tar.gz"
      sha256 "9e17d9ea6c7c3ee093cf2c6bbb198c5d9d5f77eb189bb5f82e4b5dceda613a34"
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
