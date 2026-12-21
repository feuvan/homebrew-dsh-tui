class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261221.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.2/dsh-tui-0.3.0-rc.4-20261221.2-macos-arm64.tar.gz"
      sha256 "9ca1ac1a60b7d3125b0eb58b0373334b7bfc1cc967397d28de2b87d1e7b67b61"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.2/dsh-tui-0.3.0-rc.4-20261221.2-macos-x64.tar.gz"
      sha256 "96b6e7c21219941747432005f20457ed244fbcddd30634e438515f653f15215a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.2/dsh-tui-0.3.0-rc.4-20261221.2-linux-arm64.tar.gz"
      sha256 "6c7cce4969048887e3a973cb8dc952237481b08fd2fdc3379ead0ad708deffec"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261221.2/dsh-tui-0.3.0-rc.4-20261221.2-linux-x64.tar.gz"
      sha256 "a260c8b5a2b2963e80c44d7c131ba1413f3046aa77ba7412ffea427c873220b6"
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
