-- ============================================================================
-- neo-tree.lua : ファイルエクスプローラー（左サイドのツリー表示）
-- ----------------------------------------------------------------------------
-- ディレクトリ構造をツリーで表示し、ファイルの作成/リネーム/削除や
-- 開く操作ができる。<leader>e でトグル表示する。
--
-- ツリー内では a=新規作成, d=削除, r=リネーム, ?=ヘルプ表示 が使える。
-- ============================================================================

return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- ファイル種別アイコン（要 Nerd Font）
    "MunifTanjim/nui.nvim",        -- UI コンポーネントライブラリ
  },
  cmd = "Neotree", -- :Neotree コマンドでも遅延読み込みされるようにする
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "ファイルツリー開閉 (explorer)" },
  },
  init = function()
    -- nvim を「ディレクトリ指定」で起動したとき(例: `nvim .`)、標準の netrw が
    -- 主画面に開いてしまうのを防ぎ、代わりに neo-tree を読み込ませる。
    -- (これと下の hijack_netrw_behavior が揃って初めて二重表示が消える)
    if vim.fn.argc(-1) == 1 then
      local stat = vim.uv.fs_stat(vim.fn.argv(0))
      if stat and stat.type == "directory" then
        require("neo-tree")
      end
    end
  end,
  config = function()
    require("neo-tree").setup({
      window = {
        mappings = {
          -- neo-tree はデフォルトで <space> を toggle_node(開閉)に割り当てる。
          -- leader が Space のため、ツリー内で <leader>fg 等が発火しなくなる。
          -- "none" で無効化し、Space を leader として通す。
          -- 開閉は <CR>(Enter) で行える。
          ["<space>"] = "none",
        },
      },
      filesystem = {
        follow_current_file = { enabled = true }, -- 今開いているファイルにツリーを追従
        use_libuv_file_watcher = true,            -- ファイル変更を自動検知して更新
        -- ディレクトリを開いたとき、標準の netrw ではなく neo-tree を使う。
        -- "open_current" = 今のウィンドウを neo-tree で置き換える（netrw の代替）。
        hijack_netrw_behavior = "open_current",
      },
    })
  end,
}
