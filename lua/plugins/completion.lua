-- ============================================================================
-- completion.lua : blink.cmp（入力補完エンジン）
-- ----------------------------------------------------------------------------
-- 入力中に候補を出すポップアップ補完。LSP からの補完候補・バッファ内の単語・
-- パスなどを統合して表示する。LSP(lsp.lua)と組み合わせて初めて賢く効く。
--
-- blink.cmp は設定が少なく動作も速い、近年主流の補完プラグイン。
-- ============================================================================

return {
  "saghen/blink.cmp",
  event = "InsertEnter",          -- 挿入モードに入ったとき読み込む
  version = "*",                  -- リリース版（Rust製ファジーマッチャの事前ビルドを使う）
  dependencies = {
    "rafamadriz/friendly-snippets", -- 各言語の汎用スニペット集
  },
  -- @module / @type はエディタ補完用の型ヒント注釈（無くても動く）
  ---@module "blink.cmp"
  ---@type blink.cmp.Config
  opts = {
    -- キーマップのプリセット。"default" は <C-space>補完開始, <C-n>/<C-p>選択,
    -- <C-y>確定, <C-e>キャンセル。
    keymap = { preset = "default" },

    appearance = {
      nerd_font_variant = "mono", -- アイコン表示の調整（Nerd Font 利用時）
    },

    -- 補完候補の供給元。lsp/path/snippets/buffer を標準で使う。
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    -- ドキュメントを自動でポップアップ表示する。
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
  },
}
