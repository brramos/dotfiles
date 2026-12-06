-- Run tests in a terminal pane next to the editor:
--   inside tmux -> vimux pane; inside Rex -> a Rex split below the editor;
--   anywhere else -> Neovim's built-in terminal.

local rex_block = nil -- Rex pane reused for test runs

local function rex_alive(id)
  return id ~= nil and vim.system({ "rex", "block", "inspect", id, "--json" }):wait().code == 0
end

local function rex_strategy(cmd)
  if not rex_alive(rex_block) then
    local res = vim.system({
      "rex", "split", "-b", vim.env.REX_BLOCK, "--split=below", "--ratio", "30",
      "--focus=false", "--label", "Tests", "-c", vim.fn.getcwd(), "--json",
    }):wait()
    local ok, out = pcall(vim.json.decode, res.stdout or "")
    if res.code ~= 0 or not ok or not out.block_ids then
      vim.notify("rex split failed: " .. (res.stderr or ""), vim.log.levels.ERROR)
      return
    end
    rex_block = out.block_ids[1]
  end
  vim.system({ "rex", "send", "-b", rex_block, "clear; " .. cmd .. "\n" }):wait()
end

return {
  "vim-test/vim-test",
  dependencies = { "preservim/vimux" },
  config = function()
    vim.g["test#custom_strategies"] = { rex = rex_strategy }
    -- Use `pytest` from PATH (active venv / conda env), not `python3 -m pytest`:
    -- python3 can resolve to Homebrew's Python even when an env is active.
    vim.g["test#python#pytest#executable"] = "pytest"
    if vim.env.TMUX then
      vim.g["test#strategy"] = "vimux"
    elseif vim.env.REX_BLOCK and vim.fn.executable("rex") == 1 then
      vim.g["test#strategy"] = "rex"
    else
      vim.g["test#strategy"] = "neovim"
    end

    vim.keymap.set("n", "<leader>t", ":TestNearest<CR>")
    vim.keymap.set("n", "<leader>T", ":TestFile<CR>")
    vim.keymap.set("n", "<leader>a", ":TestSuite<CR>")
    vim.keymap.set("n", "<leader>l", ":TestLast<CR>")
    vim.keymap.set("n", "<leader>g", ":TestVisit<CR>")
  end,
}
