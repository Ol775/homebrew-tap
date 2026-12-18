# Homebrew tap

Casks for Ol775's macOS apps (Apple silicon and Intel), and a formula for Media check.

```sh
brew install --cask Ol775/tap/claude-usage    # menu bar app for your Claude session and weekly limits (macOS 13+)
brew install --cask Ol775/tap/task-manager    # native Windows-style task manager (macOS 15+)
brew install Ol775/tap/media-check           # health check for a media library, with a web dashboard
```

- [Media check](https://github.com/Ol775/media-check)
- [Claude Usage](https://github.com/Ol775/Claude-Usage)
- [Task Manager](https://github.com/Ol775/macos-task-manager)

Update with `brew upgrade --cask <name>` (both apps also update themselves), or `brew upgrade media-check && brew services restart media-check`.
