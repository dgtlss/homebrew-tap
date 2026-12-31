class Capillary < Formula
  desc "Build native desktop applications with Blood and web technologies"
  homepage "https://github.com/dgtlss/capillary-sdk"
  url "https://github.com/dgtlss/capillary-sdk/releases/download/v1.2.0/capillary-sdk-1.2.0.zip"
  version "1.2.0"
  sha256 "8d67f57e5c37b97085d8bee25c930420d6b955f1422dbd5aa0762d6417234586"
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
