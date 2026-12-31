class Capillary < Formula
  desc "Build native desktop applications with Blood and web technologies"
  homepage "https://github.com/dgtlss/capillary-sdk"
  url "https://github.com/dgtlss/capillary-sdk/releases/download/v1.1.0/capillary-sdk-1.1.0.zip"
  version "1.1.0"
  sha256 "8202dc7fa19ef7ba2c325e87717a3903ae04fdc528b8f2fb64272a1dcd89f01f"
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
