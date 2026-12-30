cask "sourcework" do
  version "1.0.0,19"
  sha256 "44a7d181bdcd69259271ee42507cf084612581322f5e4a2c328ca7171b2a904a"

  url "https://github.com/J-Reed700/sourcework/releases/download/app/v#{version.csv.first}-r#{version.csv.second}/Lattice_#{version.csv.first}_aarch64.dmg"
  name "Sourcework"
  desc "Local-first AI knowledge base, Git reviewer, and study workbench"
  homepage "https://github.com/J-Reed700/sourcework"

  livecheck do
    url "https://github.com/J-Reed700/sourcework/releases"
    regex(%r{href=.*?/tag/app/v(\d+(?:\.\d+)+)-r(\d+)["' >]}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  # Release 19 was built before the rename, so it still installs as Lattice.app.
  app "Lattice.app"

  zap trash: [
    "~/Library/Application Support/tech.lattice.app",
    "~/Library/Caches/tech.lattice.app",
    "~/Library/Preferences/tech.lattice.app.plist",
    "~/Library/Saved Application State/tech.lattice.app.savedState",
  ]

  caveats <<~EOS
    Sourcework is not signed or notarized yet. On first launch, if macOS blocks it,
    open System Settings -> Privacy & Security and click "Open Anyway"
    (or install with `brew install --cask --no-quarantine j-reed700/tap/sourcework`).
  EOS
end
