return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000, -- needs to be loaded in first
  config = function()
    require("tiny-inline-diagnostic").setup({
      -- 診断の文字は背景色付きの帯で表示する。nordic は警告と型・エラーとマクロが同系色で、
      -- 文字色だけだとコードと見分けにくいため
      transparent_bg = false,
      transparent_cursorline = true,
      hi = {
        -- 端末の背景を透明にしているので、Normal ではなく nordic の背景色と混ぜて帯の色を作る
        mixing_color = "#242933",
        background = "None",
      },
      options = {
        multilines = {
          enabled = true,
          always_show = true,
        },
        overwrite_events = { "DiagnosticChanged" },
      },
    })
    vim.diagnostic.config({ virtual_text = false })
  end,
}
