cask "rar-bin" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "7.30"
  sha256 arm:          "c13cb0b0c28c20c2665183641cb98e603208f4ed0bce25eadaffa757ef4c2a49",
         x86_64_linux: "34831e28e6171ec02c2c099d84062740160835db0b81c9a4935d472163bfa3da"

  url "https://www.rarlab.com/rar/rar#{os}-#{arch}-#{version.no_dots}.tar.gz"
  name "RAR Archiver"
  desc "Archive manager for data compression and backups"
  homepage "https://www.rarlab.com/"

  livecheck do
    url "https://www.rarlab.com/download.htm"
    regex(/>\s*RAR\s+for\s+(?:macOS|Linux).*?v?(\d+(:?\.\d+)+)\s*</i)
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  preflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{staged_path}}"],
          must_succeed: false
    end
  end

  binary "rar/rar"
  binary "rar/unrar"
  artifact "rar/default.sfx", target: "#{HOMEBREW_PREFIX}/lib/default.sfx"
  artifact "rar/rarfiles.lst", target: "#{HOMEBREW_PREFIX}/etc/rarfiles.lst"
end
