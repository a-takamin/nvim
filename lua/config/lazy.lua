-- ============================================================================
-- lazy.lua : プラグインマネージャー lazy.nvim の初期化
-- ----------------------------------------------------------------------------
-- lazy.nvim とは、プラグインのインストール・更新・遅延読み込みを管理する仕組み。
-- ここでは「lazy.nvim 自体を自動で用意する処理(=bootstrap)」と「どこから
-- プラグイン定義を読み込むか」を指定する。
--
-- プラグインの実体は lua/plugins/ ディレクトリ配下に1ファイルずつ置き、
-- 下の { import = "plugins" } でまとめて取り込む構成にしている。
-- ============================================================================

-- --- lazy.nvim 本体の bootstrap ----------------------------------------------
-- 初回起動時、lazy.nvim がまだ無ければ GitHub から clone してくる。
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "lazy.nvim のクローンに失敗しました:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

-- clone した lazy.nvim を Lua のランタイムパス先頭に追加して require 可能にする。
vim.opt.rtp:prepend(lazypath)

-- --- lazy.nvim のセットアップ ------------------------------------------------
require("lazy").setup({
  -- lua/plugins/ 配下の全ファイルをプラグイン定義として読み込む。
  spec = {
    { import = "plugins" },
  },
  -- プラグイン更新チェックは自動で行わない（必要なら :Lazy で手動更新）。
  checker = { enabled = false },
  -- インストール時に試すカラースキーム（起動直後の見た目崩れを防ぐ）。
  install = { colorscheme = { "tokyonight", "habamax" } },
})
