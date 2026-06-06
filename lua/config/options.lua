-- ============================================================================
-- options.lua : Neovim の基本的な挙動・見た目の設定
-- ----------------------------------------------------------------------------
-- vim.opt.xxx = ... で各種オプションを設定する。
-- (旧来の Vim script の `set number` などが、Lua では vim.opt.number = true)
-- ============================================================================

-- --- leader キー -------------------------------------------------------------
-- leader は「自分用ショートカットの起点」となるキー。多くの設定で Space を使う。
-- ★重要: leader はプラグイン読み込みより前に設定する必要があるため、最初に行う。
vim.g.mapleader = " "      -- グローバル leader を Space に
vim.g.maplocalleader = " " -- ファイルタイプ固有のローカル leader も Space に

-- --- mason のツールを PATH に通す -------------------------------------------
-- mason がインストールした実行ファイル(LSPサーバー, tree-sitter CLI, フォーマッタ等)は
-- ~/.local/share/nvim/mason/bin に置かれる。ここを PATH の先頭に足しておくと、
-- Neovim が起動するサブプロセス（パーサーのビルドや LSP 起動）から見つけられる。
-- stdpath を使うのでマシンやユーザー名に依存しない。
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin" .. ":" .. vim.env.PATH

local opt = vim.opt

-- --- 行番号 ------------------------------------------------------------------
opt.number = true         -- 行番号を表示
opt.relativenumber = true -- カーソル行からの相対行番号（移動コマンドが打ちやすい）

-- --- インデント --------------------------------------------------------------
opt.expandtab = true   -- Tab キーでタブ文字ではなくスペースを挿入
opt.shiftwidth = 2     -- 自動インデント1段階の幅（スペース2個）
opt.tabstop = 2        -- タブ文字の表示幅
opt.smartindent = true -- 構文に応じて賢く自動インデント

-- --- 検索 --------------------------------------------------------------------
opt.ignorecase = true -- 検索時に大文字小文字を区別しない
opt.smartcase = true  -- ただし検索語に大文字が含まれる場合は区別する
opt.hlsearch = true   -- 検索結果をハイライト
opt.incsearch = true  -- 入力中に逐次検索

-- --- 見た目 ------------------------------------------------------------------
opt.termguicolors = true -- 24bit カラーを有効化（カラースキームの発色に必須）
opt.signcolumn = "yes"   -- 行左のサイン列を常に表示（gitやLSP診断のマーク用。幅が揺れない）
opt.cursorline = true    -- カーソル行を強調
opt.wrap = false         -- 長い行を折り返さない
opt.scrolloff = 8        -- 上下8行の余白を保ってスクロール（カーソルが端に行きすぎない）
opt.colorcolumn = "80"   -- 80桁目に縦線（行の長さの目安）

-- --- 編集体験 ----------------------------------------------------------------
opt.mouse = "a"                       -- マウス操作を有効化
opt.clipboard = "unnamedplus"         -- OS のクリップボードと yank/paste を共有
opt.undofile = true                   -- 終了後も undo 履歴を保持（ファイルに保存）
opt.swapfile = false                  -- swap ファイルを作らない
opt.updatetime = 250                  -- CursorHold 発火やスワップ書込みの間隔(ms)。LSPの反応が良くなる
opt.timeoutlen = 400                  -- キーシーケンス待ち時間(ms)
opt.splitright = true                 -- 縦分割は右側に開く
opt.splitbelow = true                 -- 横分割は下側に開く

-- --- 表示文字 ----------------------------------------------------------------
opt.list = true                                    -- 不可視文字を表示
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" } -- タブ・行末スペース・改行なしスペースを可視化
