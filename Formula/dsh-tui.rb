class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.2-20261217.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261217.1/dsh-tui-0.3.0-rc.2-20261217.1-macos-arm64.tar.gz"
      sha256 "357e43f086f808a29b437f61496944316b2544313d9f57e04ad28f3a424336f0"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261217.1/dsh-tui-0.3.0-rc.2-20261217.1-macos-x64.tar.gz"
      sha256 "578d3a491f607f5268efcdad2e4beb4f5fb0c98107fe380640f41f61e65a8b23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261217.1/dsh-tui-0.3.0-rc.2-20261217.1-linux-arm64.tar.gz"
      sha256 "3ef7d1911934f9236daf3b512afa29828a7109c42ecd08b55498f473a54fb0ac"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.2-20261217.1/dsh-tui-0.3.0-rc.2-20261217.1-linux-x64.tar.gz"
      sha256 "36fb441c181ab75f144fed015c608b4166f1b2387e5a0e49abec794cce9adc68"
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
