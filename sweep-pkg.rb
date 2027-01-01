class SweepPkg < Formula
  desc "Multi-environment package diagnostics, guarded operations, link repair and manifests for AI agents"
  homepage "https://github.com/JadeSnow7/Sweepkg"
  # Original Apache-2.0 v0.5.0 binaries were migrated byte for byte to the current repository.
  # Their version, license and SHA-256 values remain unchanged.
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/JadeSnow7/Sweepkg/releases/download/v0.5.0/sweep-pkg_0.5.0_darwin_arm64.tar.gz"
      sha256 "3b89c3180205286e9894e88103579790fc95a00b5051a20189d71407928c14c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/JadeSnow7/Sweepkg/releases/download/v0.5.0/sweep-pkg_0.5.0_linux_x86_64.tar.gz"
      sha256 "c996131afce43443631af4e3fbccdba815b036a60b041cbf15ac0b2618e10b6e"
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
    assert_match '"agent_capabilities"', shell_output("#{bin}/sweep-pkg agent capabilities")
  end
end
