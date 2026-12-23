# o11y-1-flash-cli

Grafana O11y-1 Flash 向けの Go 製 TUI です。現在は項目選択の試作段階で、モデルや GPU は不要です。

## VS Code と WSL での開発

Windows 側に VS Code と WSL 拡張機能をインストールします。WSL 2 側には Git、Go 1.27.5 以降、Make、curl、tar、sha256sum を用意し、WSL のターミナルで実行します。

```sh
mkdir -p ~/src
cd ~/src
git clone https://github.com/name0euph/o11y-1-flash-cli.git
cd o11y-1-flash-cli
code .
```

VS Code の左下に WSL の接続先が表示されたら、Go 拡張機能を WSL 側にインストールします。Dev Container は不要です。

統合ターミナルで `go run .` を実行すると TUI が起動します。上下キーで移動し、スペースで選択を切り替え、`q` で終了します。

## Windows x64 向けビルド

| コマンド | 出力 |
| --- | --- |
| `make build` | `dist/` 配下に Windows 用の exe |
| `make snapshot` | 同じ exe と配布用 ZIP（公開なし） |

初回は GoReleaser を自動で `.bin/` にインストールします。どちらのコマンドも `dist/` を作り直します。WSL から `explorer.exe dist` で出力先を開き、Windows Terminal で exe を実行できます。

ビルド対象は `.goreleaser.yaml` で管理しています。ローカルでは作業中のファイルを維持するため、正式リリース前の `go mod tidy` と `go generate ./...` をスキップします。GitHub Releases への公開は `v*` タグの push 時に行います。

## 開発用チェック

Linux / macOS（amd64、arm64）に対応しています。sha256sum の代わりに shasum も使えます。

```sh
make tools  # 初回とツール更新時に .bin/ へインストール
make check  # テスト、go vet、lint、脆弱性検査
```

- `make lint` は golangci-lint の標準リンターと gosec でコードを検査し、gofmt と goimports の整形差分も確認します。
- 続いて実行する declscope は、`.declscope.yaml` で Go と同様に非公開の名前を同じパッケージ内で共有できるように設定しています。
- `make fmt` は gofmt と goimports で Go ファイルを整形し、import を整理します。
- `make vuln` は govulncheck を実行します。`https://vuln.go.dev` への接続が必要です。

GitHub Actions の CI は `main` 宛てのプルリクエストでのみ実行されます。
