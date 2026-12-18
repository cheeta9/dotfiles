-- Rust のファイルを開いたときだけ使うキー。結果は下に分割したターミナルに出す
-- 窓を閉じたら（sq でも q でも）ターミナルのバッファごと消えるようにしている
local function cargo(cmd)
    return function()
        vim.cmd("split")
        vim.cmd.terminal("cargo " .. cmd)
        vim.bo.bufhidden = "wipe"
        vim.keymap.set("n", "q", "<Cmd>close<CR>", { buffer = true, desc = "close cargo output" })
    end
end

vim.keymap.set("n", "<Leader>cr", cargo("run"), { buffer = true, desc = "cargo run" })
vim.keymap.set("n", "<Leader>ct", cargo("test"), { buffer = true, desc = "cargo test" })
vim.keymap.set("n", "<Leader>cc", cargo("clippy"), { buffer = true, desc = "cargo clippy" })
