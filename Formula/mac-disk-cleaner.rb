class MacDiskCleaner < Formula
  desc "Find and safely delete what's filling your Mac's disk (caches, Xcode, node_modules)"
  homepage "https://openstruct.github.io/mac-disk-cleaner/"
  url "https://github.com/OpenStruct/mac-disk-cleaner/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "0cd455f67b8bbac65482ed83d006ac8ba83f66412dfd297a2694592d357ea775"
  license "MIT"
  head "https://github.com/OpenStruct/mac-disk-cleaner.git", branch: "main"

  depends_on :macos

  def install
    libexec.install "diskclean.py", "index.html", "static"
    # Uses the python3 from Apple's Command Line Tools, which Homebrew already requires.
    (bin/"mac-disk-cleaner").write <<~SH
      #!/bin/bash
      exec /usr/bin/python3 "#{libexec}/diskclean.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run `mac-disk-cleaner` to scan your home folder in the browser (http://127.0.0.1:8765).
      To include folders protected by macOS, give your terminal Full Disk Access in
      System Settings → Privacy & Security.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-disk-cleaner --version")
    assert_path_exists libexec/"index.html"
    assert_path_exists libexec/"static/MonaSans.woff2"
  end
end
