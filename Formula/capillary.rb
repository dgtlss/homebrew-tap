class Capillary < Formula
  desc "Build native desktop applications with Blood and web technologies"
  homepage "https://github.com/dgtlss/capillary-sdk"
  url "https://github.com/dgtlss/capillary-sdk/releases/download/v1.3.1/capillary-sdk-1.3.1.zip"
  version "1.3.1"
  sha256 "7b53e54c83e0e28b57f854ce4513ac95b06e0626ec739deea7fdd66e98418e18"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*", ".[!.]*"]
    bin.mkpath
    (bin/"capillary").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/capillary" "$@"
    SH
    chmod 0755, bin/"capillary"
  end

  test do
    assert_equal "Capillary #{version}", shell_output("#{bin}/capillary --version").strip
    system bin/"capillary", "new", "Demo", "--id", "dev.example.demo"
    assert_path_exists testpath/"Demo/capillary.json"
  end
end
