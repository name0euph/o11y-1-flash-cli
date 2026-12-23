# o11y-1-flash-cli

Grafana O11y-1 Flash 向けの Go 製 CLI。現在はヘルプ表示のみ。モデルや GPU は不要です。

## 実行

Go 1.27.5 以降でリポジトリ直下から実行します。

```sh
go run . --help
```

## ビルド

```powershell
go build -o dist/o11y-1-flash-cli.exe .
.\dist/o11y-1-flash-cli.exe --help
```

## 開発用チェック

Linux / macOS（amd64、arm64）で Go、Make、curl、tar と sha256sum または shasum を使います。Windows では WSL で実行できます。

```sh
make tools  # 初回とツール更新時に dist/tools へインストール
make check  # テスト、go vet、lint、脆弱性検査
```

- `make lint` は golangci-lint の標準リンターと gosec でコードを検査し、gofmt と goimports の整形差分も確認します。
- 続いて実行する declscope は、`.declscope.yaml` で Go と同様に非公開の名前を同じパッケージ内で共有できるように設定しています。
- `make fmt` は gofmt と goimports で Go ファイルを整形し、import を整理します。
- `make vuln` は govulncheck を実行します。`https://vuln.go.dev` への接続が必要です。

GitHub Actions でもプルリクエストと main への push 時に同じ手順を実行します。
