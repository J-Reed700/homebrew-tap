cask "sourcework" do
  version "1.0.0,54"
  sha256 "7bc84db818af88797cf36bd402e46f388e48c208b0254a1ba137539b25190439"

  url "https://github.com/J-Reed700/sourcework/releases/download/app/v#{version.csv.first}-r#{version.csv.second}/Sourcework_#{version.csv.first}_aarch64.dmg"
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

  app "Sourcework.app"

  # Notes mirrored as Markdown in ~/Sourcework are the user's own files, so they stay.
  # The tech.lattice.app folders are where release 19 keeps its data.
  zap trash: [
    "~/.cache/sourcework",
    "~/.sourcework",
    "~/Library/Application Support/sourcework",
    "~/Library/Application Support/tech.lattice.app",
    "~/Library/Application Support/tech.sourcework.desktop",
    "~/Library/Caches/sourcework",
    "~/Library/Caches/tech.lattice.app",
    "~/Library/Caches/tech.sourcework.desktop",
    "~/Library/Preferences/tech.lattice.app.plist",
    "~/Library/Preferences/tech.sourcework.desktop.plist",
    "~/Library/Saved Application State/tech.lattice.app.savedState",
    "~/Library/Saved Application State/tech.sourcework.desktop.savedState",
    "~/Library/WebKit/tech.lattice.app",
    "~/Library/WebKit/tech.sourcework.desktop",
  ]

  caveats <<~EOS
    Sourcework is not signed or notarized yet. On first launch, if macOS blocks it,
    open System Settings -> Privacy & Security and click "Open Anyway".
  EOS
end
