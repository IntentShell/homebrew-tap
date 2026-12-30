class Intentshell < Formula
  desc "Intent-aware, snapshot-safe, AI-native shell"
  homepage "https://github.com/IntentShell/IntentShell"
  url "https://github.com/IntentShell/IntentShell/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "26978a2b85a501bd5491d98ce1bcfe0800032dbfd8f1cfd3ce14cd6020cadb54"
  license "GPL-2.0-only"
  head "https://github.com/IntentShell/IntentShell.git", branch: "master"

  depends_on "rust" => :build
  depends_on "logrotate"

  def install
    # Only the shell: the native modules are separate packages upstream.
    system "cargo", "install", "--bin", "ish", *std_cargo_args
    man1.install "man/ish.1"
    man5.install "man/ish-config.5"
    man7.install Dir["man/*.7"]
  end

  test do
    ENV["INTENTSHELL_HOME"] = testpath/"state"
    assert_match version.to_s, shell_output("#{bin}/ish --version") unless build.head?
    assert_equal "hello\n", shell_output("#{bin}/ish -c 'echo hello'")
  end
end
