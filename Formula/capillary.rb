class Capillary < Formula
  desc "Build native desktop applications with Blood and web technologies"
  homepage "https://github.com/dgtlss/capillary-sdk"
  url "https://github.com/dgtlss/capillary-sdk/releases/download/v1.5.0/capillary-sdk-1.5.0.zip"
  version "1.5.0"
  sha256 "aac9b0915fbb053c2bc82cd7c417b140b2edfb6b7acf64bd2835fdf15dd2546b"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*", ".[!.]*"]
    bin.mkpath
    (bin/"capillary").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("python@3.12")}/python3.12" "#{libexec}/capillary" "$@"
    SH
    chmod 0755, bin/"capillary"
  end

  test do
    assert_equal "Capillary #{version}", shell_output("#{bin}/capillary --version").strip
    system bin/"capillary", "new", "Demo", "--id", "dev.example.demo"
    assert_path_exists testpath/"Demo/capillary.json"
  end
end
