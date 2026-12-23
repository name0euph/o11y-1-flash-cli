# o11y-1-flash-cli

Grafana O11y-1 Flash 向けの Go 製 TUI です。現在は項目選択の試作段階で、モデルや GPU は不要です。

## VS Code と WSL での開発

Windows 側に VS Code と WSL 拡張機能をインストールします。WSL 2 側には Git と [mise](https://mise.jdx.dev/getting-started.html) を用意し、WSL のターミナルで実行します。

```sh
mkdir -p ~/src
cd ~/src
git clone https://github.com/name0euph/o11y-1-flash-cli.git
cd o11y-1-flash-cli
mise trust
mise install --locked
code .
```

VS Code の左下に WSL の接続先が表示されたら、Go 拡張機能を WSL 側にインストールします。Dev Container は不要です。

統合ターミナルで `mise exec -- go run .` を実行すると TUI が起動します。上下キーで移動し、スペースで選択を切り替え、`q` で終了します。

## Windows x64 向けビルド

| コマンド | 出力 |
| --- | --- |
| `mise run build` | `dist/` 配下に Windows 用の exe |
| `mise run snapshot` | 同じ exe と配布用 ZIP（公開なし） |

どちらのコマンドも `dist/` を作り直します。WSL から `explorer.exe dist` で出力先を開き、Windows Terminal で exe を実行できます。

ビルド対象は `.goreleaser.yaml` で管理しています。ローカルでは作業中のファイルを維持するため、正式リリース前の `go mod tidy` と `go generate ./...` をスキップします。GitHub Releases への公開は `v*` タグの push 時に行います。

## 開発用チェック

ツールのバージョンとタスクは `mise.toml` で管理します。設定を確認してから初回の `mise trust` を実行してください。ツールのバージョン指定を変更したら `mise lock` と `mise install --locked` を実行し、生成された `mise.lock` の差分を確認して一緒にコミットします。

| コマンド | 内容 |
| --- | --- |
| `mise run check` | test、lint、vuln を順に実行 |
| `mise run test` | go test と go vet |
| `mise run lint` | golangci-lint（標準リンター、gosec、整形差分）と declscope |
| `mise run fmt` | gofmt と goimports で整形 |
| `mise run vuln` | govulncheck による脆弱性検査（vuln.go.dev への接続が必要） |

GitHub Actions の CI は `main` 宛てのプルリクエストでのみ `mise run check` を実行します。
