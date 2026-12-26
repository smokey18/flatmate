<h1 align="center">
  <img src="docs/readme/icon.png" alt="Flatmate icon, a grumpy sticky note" width="128" height="128"><br>
  Flatmate
</h1>

<p align="center">
  A Mac app that leaves passive-aggressive sticky notes about how you use your Mac.
</p>

<p align="center">
  <a href="https://github.com/smokey18/flatmate/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/release/smokey18/flatmate.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;v=0.1.0&amp;label=RELEASE&amp;logo=lu:Tag&amp;valueColor=6D9BFF" /><img alt="Latest release" src="https://shieldcn.dev/github/release/smokey18/flatmate.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;v=0.1.0&amp;label=RELEASE&amp;logo=lu:Tag&amp;valueColor=296BF2" /></picture></a>
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/MACOS-14%2B.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;logo=apple" /><img alt="macOS 14 or later" src="https://shieldcn.dev/badge/MACOS-14%2B.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;logo=apple" /></picture>
  <a href="LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/LICENCE-MIT.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;logo=lu:Scale" /><img alt="MIT licence" src="https://shieldcn.dev/badge/LICENCE-MIT.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;logo=lu:Scale" /></picture></a>
</p>

<p align="center">
  <img src="docs/readme/notes.gif" alt="Three handwritten sticky notes unroll onto a Mac screen, complain about the battery, the messy Desktop and a lack of restarts, then peel off">
</p>

Your Mac has opinions about you. Now it writes them down. There are over 250 notes, and they never leave your Mac.

## Install

You need a Mac with Apple silicon (M1 or newer), macOS 14 or newer, and [Homebrew](https://brew.sh). Paste this into Terminal:

```sh
brew install --cask smokey18/tap/flatmate
```

Then open Flatmate from Spotlight. A grumpy sticky note appears in your menu bar, and your first note says hello.

Flatmate isn't signed by Apple yet, so the install also clears the warning macOS would normally show.

To update later, run `brew upgrade flatmate`

## What annoys it

- opening the same app 15 times in an hour
- letting the battery drop to 10% without plugging in
- being up between 1 and 5 AM
- 25 or more files on your Desktop
- going a week without a restart
- ignoring its notes

macOS will ask if Flatmate can see your Desktop. It only counts the files and never opens them, and you can say no.

## Use

Click a note to peel it off. To get one right away, press **⌃⇧N** (Control, Shift and N).

You get up to 4 notes a day, and they wait while you're on a call or watching a video. Click the sticky note in your menu bar for Settings, where you can:

- open Flatmate at login
- change the shortcut
- choose how many notes you get a day
- set quiet hours
