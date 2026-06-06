-- ============================================================================
-- treesitter.lua : nvim-treesitter（高精度な構文解析）
-- ----------------------------------------------------------------------------
-- Treesitter はソースコードを「構文木」として解析する仕組み。これにより
-- 正規表現ベースより正確なシンタックスハイライトが得られる。
--
-- ★ブランチについて:
--   nvim-treesitter には旧来の master と、新しい main の2系統がある。
--   master は既にアーカイブ済みで、最新 Neovim ではパーサーとクエリの
--   バージョンずれによるエラーが起きやすい。そのため Neovim 0.11+ 向けに
--   作り直された main ブランチを使う。main は設定方法が master と異なる:
--     - require("nvim-treesitter").install({...}) でパーサーを導入
--     - ハイライトは FileType ごとに vim.treesitter.start() で有効化
-- ============================================================================

-- ハイライトを有効にしたい言語＝パーサーを導入する言語の一覧
local langs = {
  "lua", "vim", "vimdoc", "query",        -- Neovim 設定編集に有用
  "javascript", "typescript", "tsx",      -- TS/JS
  "python",                               -- Python
  "json", "yaml", "toml",                 -- 設定ファイル形式
  "markdown", "markdown_inline",          -- Markdown
  "html", "css", "bash", "gitignore",     -- 周辺でよく触る形式
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",     -- 現行の安定系統（master はアーカイブ済み）
  lazy = false,        -- 構文ハイライトは起動時から効かせたい
  build = ":TSUpdate", -- インストール/更新時にパーサーを最新化
  config = function()
    -- 指定言語のパーサーを導入（未導入のものだけ取得。導入済みはスキップ）。
    require("nvim-treesitter").install(langs)

    -- ファイルを開いたとき、そのファイルタイプに対応するパーサーがあれば
    -- Treesitter による構文ハイライトを有効化する。
    -- （pcall で囲み、対応パーサーが無いファイルでもエラーにしない）
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("my-treesitter-start", { clear = true }),
      callback = function(event)
        pcall(vim.treesitter.start, event.buf)
      end,
    })
  end,
}
