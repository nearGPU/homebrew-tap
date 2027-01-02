class Ngpu < Formula
  desc "Scale-to-zero multi-provider GPU inference CLI, worker, and gateway"
  homepage "https://github.com/nearGPU/neargpu"
  version "0.4.0"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/nearGPU/neargpu/releases/download/v0.4.0/neargpu-v0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "ee3564c4bb8d9d3dbb44a2108b5609c0b5f54282574f1e2da9480c32b6151ca5"

  def install
    bin.install "ngpu"
    bin.install "neargpu-node-agent"
    bin.install "neargpu-gateway"
  end

  def caveats
    <<~EOS
      Worker nodes use `llama-server` by default:
        brew install llama.cpp

      For Thunderbolt multi-Mac MLX checkpoint folders (`--engine mlx`),
      install `mlx-lm>=0.32` in Python 3.11+ and set `MLX_PYTHON_BIN`.
    EOS
  end

  test do
    assert_match "Scale-to-Zero GPU Inference Operator CLI", shell_output("#{bin}/ngpu --help")
    assert_match "usage: neargpu-node-agent seed-s3", shell_output("#{bin}/neargpu-node-agent seed-s3 2>&1", 1)
    assert_predicate bin/"neargpu-gateway", :executable?
  end
end
