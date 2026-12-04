class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.2.3-alpha.3-20261204.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.2.3-alpha.3-20261204.1/dsh-tui-0.2.3-alpha.3-20261204.1-macos-arm64.tar.gz"
      sha256 "7a4897af6c5aa84d301b499e9449a8a8e8c5e01d8e1cdbf4d63b6c5f44d8521c"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.2.3-alpha.3-20261204.1/dsh-tui-0.2.3-alpha.3-20261204.1-macos-x64.tar.gz"
      sha256 "14056f9c8b0f72170727673d1646e4dcaf0e86eb6eb632b0ecacb72c55e08520"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.2.3-alpha.3-20261204.1/dsh-tui-0.2.3-alpha.3-20261204.1-linux-arm64.tar.gz"
      sha256 "acc320adc1f5236a4102b4c3fbccce67ecdc9623d4f2339b613b851f433f0ec9"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.2.3-alpha.3-20261204.1/dsh-tui-0.2.3-alpha.3-20261204.1-linux-x64.tar.gz"
      sha256 "dd30a317a0b1e6beab21ca2e87d72c9b1277b0d0fa3c8c70556f500a738a62c9"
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
