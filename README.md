# homebrew-tap

Homebrew tap for yasuguin's tools.

```sh
brew trust yasuguin/tap
brew install --cask yasuguin/tap/gmn-cli   # gmn: Gemini API and Agent Platform from the terminal
brew install --cask yasuguin/tap/koetype   # KoeType: free voice typing app for macOS
```

- [gmn-cli](https://github.com/yasuguin/gmn-cli): the cask is updated by GoReleaser on each release.
- [KoeType](https://github.com/yasuguin/koetype): the cask is updated by the `Update koetype cask` workflow (weekly, or run it by hand).

## 日本語

yasuguin のツールの Homebrew tap です。上のコマンドで入れられます。

- gmn-cli の cask は、リリースのたびに GoReleaser が更新します。
- KoeType の cask は、`Update koetype cask` の workflow が週 1 回（または手動の起動で）最新の公開 Release に合わせます。
