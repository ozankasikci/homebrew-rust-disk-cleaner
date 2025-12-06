cask "rust-disk-cleaner" do
  version "0.2.1"
  sha256 "3d6960d2a58e382af93dbeb5942177e466fe4c1094cf6c14b5e4c80d51f93ef7"

  url "https://github.com/ozankasikci/rust-disk-cleaner/releases/download/v#{version}/RustDiskCleaner_#{version}_aarch64.dmg"
  name "RustDiskCleaner"
  desc "Fast disk cleanup utility built with Rust and Tauri"
  homepage "https://github.com/ozankasikci/rust-disk-cleaner"

  depends_on arch: :arm64

  app "RustDiskCleaner.app"

  zap trash: [
    "~/Library/Application Support/com.rustdiskcleaner.app",
    "~/Library/Caches/com.rustdiskcleaner.app",
    "~/Library/Preferences/com.rustdiskcleaner.app.plist",
    "~/.diskclean-trash",
  ]
end
