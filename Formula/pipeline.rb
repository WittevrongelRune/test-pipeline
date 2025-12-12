class Pipeline < Formula
  desc "Local Docker build pipeline tool"
  homepage "https://github.com/howest-ti-sep/group-04-local-docker-buildpipeline"
  url "https://github.com/howest-ti-sep/group-04-local-docker-buildpipeline/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "docker"

  def install
    system "go", "build", *std_go_args
  end

  test do
    system "#{bin}/pipeline", "validate", "--help"
  end
end