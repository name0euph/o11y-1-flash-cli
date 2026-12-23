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
