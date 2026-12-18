class DshTui < Formula
  desc "DeepSeek Harness terminal UI fork (prebuilt runtime)"
  homepage "https://github.com/feuvan/deepseek-harness"
  version "0.3.0-rc.4-20261218.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261218.1/dsh-tui-0.3.0-rc.4-20261218.1-macos-arm64.tar.gz"
      sha256 "36047fd211e1bcb6b69c6525f87db55e97bcaa65f3e246826cda596597ea5908"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261218.1/dsh-tui-0.3.0-rc.4-20261218.1-macos-x64.tar.gz"
      sha256 "39818c967503b7641684297e70f410a3170ba648841eef9d258337c7c078cf2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261218.1/dsh-tui-0.3.0-rc.4-20261218.1-linux-arm64.tar.gz"
      sha256 "13f997c91625255b0009a3ade30a04e3182f3709668988017df7d4c34b300080"
    else
      url "https://github.com/feuvan/deepseek-harness/releases/download/dsh-tui-v0.3.0-rc.4-20261218.1/dsh-tui-0.3.0-rc.4-20261218.1-linux-x64.tar.gz"
      sha256 "8c959a62dab7166dd4914774959119f5fa08b94a0047e6942135641548e29c65"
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
