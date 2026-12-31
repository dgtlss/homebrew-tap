class Capillary < Formula
  desc "Build native desktop applications with Blood and web technologies"
  homepage "https://github.com/dgtlss/capillary-sdk"
  url "https://github.com/dgtlss/capillary-sdk/releases/download/v1.4.0/capillary-sdk-1.4.0.zip"
  version "1.4.0"
  sha256 "e7a48eecff07866c09584d03fb6b068af1bc995fee1dc3c87baf45a681255c93"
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
