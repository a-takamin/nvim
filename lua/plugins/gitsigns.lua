-- ============================================================================
-- gitsigns.lua : Git の変更を行左に表示・操作する
-- ----------------------------------------------------------------------------
-- 編集中ファイルの「追加/変更/削除された行」をサイン列に表示し、
-- hunk(変更のかたまり)単位の移動・プレビュー・ステージングなどができる。
-- ============================================================================

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" }, -- ファイルを開くタイミングで読み込む
  config = function()
    require("gitsigns").setup({
      -- on_attach : gitsigns が有効になったバッファでだけキーマップを定義する。
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", gs.next_hunk, "次の変更箇所へ")
        map("n", "[h", gs.prev_hunk, "前の変更箇所へ")
        map("n", "<leader>gp", gs.preview_hunk, "変更をプレビュー (git preview)")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "行の blame 表示")
      end,
    })
  end,
}
