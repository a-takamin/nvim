# 外部依存ツール

この Neovim 設定は、Lua の設定ファイルだけでは完結しない **外部コマンド** にいくつか依存している。
設定リポジトリを clone / symlink しただけでは入らないので、**マシンごとに別途インストール**が必要。
（設定 = マシン非依存 / 外部バイナリ = マシン依存、という住み分け）

---

## ripgrep (`rg`) — 全文検索に必須

Telescope の全文検索 `<Space>fg` (`live_grep`) は **ripgrep を直接起動**して動く。
入っていないと **エラーも出ず、ただ「0 件ヒット」になる**ので気づきにくい。

### 確認

通常のターミナルで:

```sh
command -v rg && rg --version
```

実体バイナリのパス（`/opt/homebrew/bin/rg` 等）が出れば OK。

> ⚠️ **落とし穴**: `which rg` が通っても、それが **シェル関数や alias** のことがある。
> Neovim はシェルを介さず `rg` を直接起動するため、関数/alias は使われず PATH 上の
> **実体バイナリ**だけを見る。`type -a rg` や `command -v rg` で「本物のバイナリ」があるか確認すること。
> （例: Claude Code などのツールが `rg` という名前のシェル関数を定義していると、
> 　 対話シェルでは動くのに Neovim では 0 件、という状態になる）

### インストール

環境に応じて以下のいずれか:

```sh
# macOS (Homebrew)
brew install ripgrep

# Debian / Ubuntu
sudo apt install ripgrep

# Fedora
sudo dnf install ripgrep

# Arch
sudo pacman -S ripgrep

# Rust の cargo があれば OS 非依存
cargo install ripgrep

# 公式バイナリを直接配置（パッケージマネージャを使いたくない場合）
# https://github.com/BurntSushi/ripgrep/releases から取得し PATH の通った場所へ
```

インストール後、Neovim を再起動して `<Space>fg` を試す。

---

## 参考: 任意で入れると快適なもの

| ツール | 用途 | 無くても動くか |
|---|---|---|
| `fd` | ファイル検索の高速化（Telescope が自動で使う） | ○ 無ければ標準の find 相当にフォールバック |
| Nerd Font | ツリーや UI のアイコン表示 | ○ アイコンが豆腐になるだけ |

これらは必須ではない。`rg` だけは全文検索のために実質必須。
