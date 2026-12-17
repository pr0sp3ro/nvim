local set = vim.keymap.set
local cmd = vim.cmd
local g = vim.g

set("n", "<leader>q", "ZQ")
set("n", "<leader>Q", "<cmd>wqa<CR>")
set("n", "<leader>w", ":w<CR>")
vim.api.nvim_create_user_command("SaveAsRoot", function()
  local path = vim.api.nvim_buf_get_name(0)

  if path == "" or vim.bo.buftype ~= "" then
    vim.notify("SaveAsRoot requires a named file buffer", vim.log.levels.ERROR)
    return
  end

  vim.cmd("write !sudo tee -- " .. vim.fn.shellescape(path) .. " > /dev/null")

  if vim.v.shell_error == 0 then
    vim.cmd("edit!")
  else
    vim.notify("SaveAsRoot failed. Buffer changes have been preserved", vim.log.levels.ERROR)
  end
end, {})
cmd("nmap <leader>W :SaveAsRoot<CR>")

set("n", "Y", "y$")
set("x", "p", "P")

set("n", "<leader>r", "VP==")
set("n", "<leader>p", "o<esc>p==")
set("n", "<leader>P", "O<esc>P==")

set("n", "Q", "<nop>")

set("n", "n", "nzzzv")
set("n", "N", "Nzzzv")
set("n", "J", "mzJ`z")
set("v", ".", ":normal .<CR>")
set("v", "<", "<gv")
set("v", ">", ">gv")
set("n", "<leader>k", "Vypk$")
set("n", "<leader>j", "VyPj$")
set("x", "J", ":move '>+1<CR>gv-gv")
set("x", "K", ":move '<-2<CR>gv-gv")

set("n", "<leader><leader>sw", ":set wrap<CR>:set linebreak<CR>")
set("n", "<leader><leader>fh", ":set filetype=html<CR>")
set("n", "<leader><leader>fp", ":set filetype=php<CR>")
set("n", "<leader><leader>fc", ":set filetype=c<CR>")
set("n", "<leader><leader>f", ":retab! 4<CR>")

set("n", "2o", "o<esc>o")
set("n", "2O", "O<esc>O")
set("n", "g;", "A;<esc>")
set("v", "$", "$h")
set("n", "<leader>v", ":vsplit<CR>")
set("n", "<leader>x", ":split<CR>")

set("n", "vv", "^v$h")
set("n", "gC", "ggcG")
set("n", "gy", "ggVGy<c-o>")

set("n", "<leader>tn", ":tabnew<CR>")
set("n", "<leader>td", ":tabclose<CR>")
set("n", "<leader>X", "<cmd>tabclose<CR>")
set("n", "<leader>>", ":tabmove +<CR>")
set("n", "<leader><", ":tabmove -<CR>")
set("n", "<leader>.", "<cmd>tabnext<CR>")
set("n", "<leader>,", "<cmd>tabprevious<CR>")
set("n", "<leader><Tab>", "g<Tab>")
set("n", "=G", "gg=G")
set("n", "yG", "ggyG")
set("n", "<leader>'", ":%s/\"/'/g<CR>")
set("n", '<leader>"', ":%s/'/\"/g<CR>")

set("n", "{", "5k")
set("n", "}", "5j")

set("n", "<leader>u", "<cmd>Undotree<CR>")
