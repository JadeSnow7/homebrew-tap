class SweepPkg < Formula
  desc "Multi-environment package diagnostics, guarded operations, link repair and manifests for AI agents"
  homepage "https://github.com/JadeSnow7/SweepPkg"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/JadeSnow7/SweepPkg/releases/download/v0.4.0/sweep-pkg_0.4.0_darwin_arm64.tar.gz"
      sha256 "05084ff94a96e8cfecf4c387264880689b9ed28da6456f75f8d0871044f8fbd5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JadeSnow7/SweepPkg/releases/download/v0.4.0/sweep-pkg_0.4.0_linux_x86_64.tar.gz"
      sha256 "6916506e5374401fb45f5da17ece449bdbb7a331dc2e08d8edbaed79449ee693"
    end
  end

  def install
    bin.install "sweep-pkg"
    generate_completions_from_executable(bin/"sweep-pkg", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sweep-pkg --version")
    assert_match '"homebrew_formula"', shell_output("#{bin}/sweep-pkg providers --json")
    assert_match '"memory"', shell_output("#{bin}/sweep-pkg memory --top 0 --json")
    assert_match '"env_list"', shell_output("SWEEP_PKG_REGISTRY_PATH=#{testpath}/reg.json #{bin}/sweep-pkg env list --json")
    assert_match '"project_inspect"', shell_output("#{bin}/sweep-pkg project inspect #{testpath} --json")
  end
end
