class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261221.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.1/dsh-tui-0.3.0-rc.4-20261221.1-macos-arm64.tar.gz"
      sha256 "a2f3e75b1ee1761f6e608f8bcc72082d339faab26e0b9f08e806caeb0670cd0a"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.1/dsh-tui-0.3.0-rc.4-20261221.1-macos-x64.tar.gz"
      sha256 "84c405fce69ae578378180ca70698bc0ec79a445609d45172c1dc650da4ed901"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.1/dsh-tui-0.3.0-rc.4-20261221.1-linux-arm64.tar.gz"
      sha256 "649cf19a095a4b829e0da2307dab27f19c41ec94139478ffc2eac62a1093f6ad"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.1/dsh-tui-0.3.0-rc.4-20261221.1-linux-x64.tar.gz"
      sha256 "b554a6e2aa30d91a17db56a7189bd2043751d61f5b84b30aa24d50a04577b69d"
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
