-- ============================================================================
-- lsp.lua : LSP（Language Server Protocol）一式
-- ----------------------------------------------------------------------------
-- LSP は「言語サーバー」と通信して、補完・定義ジャンプ・エラー診断・
-- ホバー情報・リネームなど、IDE 相当の機能を提供する仕組み。
--
-- 役割分担:
--   mason.nvim          … 言語サーバー本体を導入・管理する（:Mason で GUI）
--   mason-lspconfig     … mason と lspconfig の名前を橋渡し＋自動インストール
--   nvim-lspconfig      … 各サーバーの起動設定のプリセット集
--
-- 対象言語: TypeScript/JavaScript(ts_ls)、Python(pyright + ruff)、Lua(lua_ls)
-- ※サーバー本体の導入には Node(npm) / Python が必要。この環境には両方ある。
-- ============================================================================

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" }, -- ファイルを開いたタイミングで起動
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },         -- サーバー導入ツール
    "mason-org/mason-lspconfig.nvim",              -- mason ↔ lspconfig 連携
    "saghen/blink.cmp",                            -- 補完。capabilities を提供してもらう
  },
  config = function()
    -- --- 1) 補完機能の能力(capabilities)を LSP に伝える ----------------------
    -- blink.cmp が「うちはこういう補完ができます」という情報をサーバーに渡す。
    -- これにより LSP の補完候補が blink.cmp 経由でリッチに表示される。
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- --- 2) LSP が有効になったバッファで使うキーマップ ------------------------
    -- LspAttach イベント = あるバッファに言語サーバーが接続した瞬間。
    -- そのバッファ限定でキーマップを張ることで、LSP の無いファイルでは無効になる。
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("my-lsp-attach", { clear = true }),
      callback = function(event)
        local function map(keys, fn, desc)
          vim.keymap.set("n", keys, fn, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        map("gd", vim.lsp.buf.definition, "定義へジャンプ (go definition)")
        map("gr", vim.lsp.buf.references, "参照一覧 (references)")
        map("gI", vim.lsp.buf.implementation, "実装へジャンプ")
        map("K", vim.lsp.buf.hover, "ホバー情報を表示")
        map("<leader>rn", vim.lsp.buf.rename, "シンボル名を一括変更 (rename)")
        map("<leader>ca", vim.lsp.buf.code_action, "コードアクション (code action)")
        map("<leader>d", vim.diagnostic.open_float, "行の診断を表示")
        map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "前の診断へ")
        map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "次の診断へ")
      end,
    })

    -- --- 3) 診断(エラー/警告)の見た目 ----------------------------------------
    vim.diagnostic.config({
      virtual_text = true,   -- 行末にエラーメッセージを表示
      underline = true,      -- 該当箇所に下線
      severity_sort = true,  -- 重大度順に並べる
      float = { border = "rounded" },
    })

    -- --- 4) 各サーバー個別の設定 ---------------------------------------------
    -- vim.lsp.config("名前", {...}) で、lspconfig のプリセットに上書き設定を足す。
    -- 全サーバー共通で capabilities を渡しておく。
    vim.lsp.config("*", { capabilities = capabilities })

    -- Lua: Neovim 設定(this の vim グローバル)を書くとき用に lua_ls を最適化
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } }, -- `vim` を未定義変数と誤検出させない
        },
      },
    })

    -- Python: 型チェック(pyright) と 高速リンタ/フォーマッタ(ruff) を併用。
    -- ruff と pyright で機能が重なる部分(import 整理など)は pyright 側を抑制。
    vim.lsp.config("pyright", {
      settings = {
        pyright = { disableOrganizeImports = true }, -- import 整理は ruff に任せる
      },
    })

    -- --- 5) mason で本体を導入し、自動で有効化 -------------------------------
    -- ensure_installed に挙げたサーバーを mason が自動インストールし、
    -- mason-lspconfig が上記 vim.lsp.config の設定で各サーバーを有効化する。
    require("mason-lspconfig").setup({
      ensure_installed = {
        "ts_ls",   -- TypeScript / JavaScript
        "pyright", -- Python の型チェック
        "ruff",    -- Python のリンタ / フォーマッタ
        "lua_ls",  -- Lua（Neovim 設定編集用）
      },
      automatic_enable = true, -- インストール済みサーバーを自動で有効化
    })
  end,
}
