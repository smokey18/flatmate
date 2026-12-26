# Flatmate

A Mac menu bar app that leaves passive-aggressive sticky notes about how you use your Mac. Swift 6, SwiftUI and AppKit, macOS 14 or later, no outside packages.

- Load the `write-swift` skill before changing Swift code.
- For Apple APIs, search the docs with the `xcode` MCP server when it is connected. Otherwise check developer.apple.com.
- Build the app with `./build.sh`. It lands in `build.noindex`, which Spotlight skips. Run `swift test` only when asked.
- All the jokes live in `Complaint.swift`. Tease the habit, never the person's looks, health, money or family. A note must fit on the paper.
- Fields added to `Diary` must be optional, or diaries saved by older versions stop loading.
- To try the app with a fake Desktop, start its binary with `CFFIXED_USER_HOME` set to a temporary folder. Settings and the diary still go to the real preferences. `defaults delete io.kmbo.flatmate` clears them.
- Don't add code comments. Put anything worth knowing here instead.
- Note papers and inks come from [Open Color](https://github.com/yeun/open-color) (MIT).
- The curl works by cutting the note along a diagonal crease and mirroring the cut part back over the paper.
- `NotePanel` skips the usual window limits because the empty space around a note, which the curl needs, reaches past the screen edge.
- `Mac.desktopFileCount` must stay `@concurrent`: its first read waits until the person answers the permission question.
- `SettingsWindow.close` drops focus first, because a number still being typed is only saved when its box loses focus.
- To release, raise the version in `Info.plist`, build, zip with `ditto -c -k --keepParent build.noindex/Flatmate.app Flatmate.zip` and attach it to a GitHub release. Then update `version` and `sha256` in `Casks/flatmate.rb` in the `smokey18/homebrew-tap` repo. Also raise `v=` in the README release badge links, because the badge service caches the old version.
