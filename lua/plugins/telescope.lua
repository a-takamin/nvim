-- ============================================================================
-- telescope.lua : ファジーファインダー（ファイル・文字列のあいまい検索）
-- ----------------------------------------------------------------------------
-- ファイル名検索・プロジェクト全文検索・最近開いたファイルなどを、
-- インクリメンタルな絞り込み UI で行える。開発作業の中心になるツール。
--
-- 全文検索(live_grep)には ripgrep(rg) が必要。この環境には導入済み。
-- ============================================================================

return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  -- dependencies : このプラグインが依存する他プラグイン。一緒に読み込まれる。
  dependencies = {
    "nvim-lua/plenary.nvim", -- 多くのプラグインが使う Lua ユーティリティ集
  },
  -- keys : 指定キーが押されたとき初めて読み込む（遅延読み込み＝起動が速くなる）。
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "ファイル検索 (find files)" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "全文検索 (grep)" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "開いているバッファ一覧" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>",    desc = "最近開いたファイル" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "ヘルプ検索" },
    { "<leader>fd", "<cmd>Telescope diagnostics<CR>", desc = "診断(エラー/警告)一覧" },
  },
  config = function()
    local actions = require("telescope.actions")
    require("telescope").setup({
      defaults = {
        -- プレビュー枠の色付けを treesitter ではなく vim 標準(正規表現)で行う。
        -- telescope のプレビュー用 treesitter 連携は nvim-treesitter の旧 master API
        -- (ft_to_lang 等)に依存しており、現行の main ブランチでは関数が無く落ちるため。
        -- ※これはプレビュー枠だけの話。実際に開いたファイルは treesitter で色付く。
        preview = { treesitter = false },
      },
      pickers = {
        buffers = {
          mappings = {
            -- バッファ一覧(<leader>fb)の中で、選択中のバッファを閉じる。
            -- i = 入力モード中のキー, n = ノーマルモード中のキー。
            i = { ["<C-d>"] = actions.delete_buffer },
            n = { ["dd"] = actions.delete_buffer },
          },
        },
      },
    })
  end,
}
