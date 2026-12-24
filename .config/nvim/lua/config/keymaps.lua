vim.g.mapleader = " "
vim.g.maplocalleader = " "
local keymap = vim.keymap.set

keymap({ 'n', 'x' }, "<Space>", "<Nop>")
keymap('x', "x", '"_x')
keymap('t', "<C-q>", [[<C-\><C-n>]])
keymap('i', "<C-l>", "<right>")
keymap({ 'n', 'i', 'x', 't' }, "<C-Tab>", [[<C-\><C-n><C-w>w]])
keymap('n', "<Esc>", function()
	vim.cmd.nohlsearch()
	vim.cmd.update()
end)

keymap('n', "<C-o>", "<C-o>zz")
keymap('n', "<C-i>", "<C-i>zz")

keymap('n', "<S-CR>", "O<Esc>")
keymap('n', "<CR>", function()
	return (vim.bo.buftype == "nofile") and "<CR>" or "o<Esc>"
end, { expr = true })

-- keymap({ 'n', 'x' }, "j", function()
-- 	return vim.v.count > 1 and "m'" .. vim.v.count .. "j" or "j"
-- end, { expr = true })
-- keymap({ 'n', 'x' }, "k", function()
-- 	return vim.v.count > 1 and "m'" .. vim.v.count .. "k" or "k"
-- end, { expr = true })

keymap('n', "R", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])
keymap('n', "<C-S-r>", [[:%s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])
keymap('x', "R", [[y:s/\V<C-R>=escape(@", '/\')<CR>//gI<Left><Left><Left>]])
keymap('x', "<C-S-r>", [[y:%s/\V<C-R>=escape(@", '/\')<CR>//gI<Left><Left><Left>]])

keymap({ 'n', 'x', 'o' }, '^', '0')
keymap({ 'n', 'x', 'o' }, '_', '^')
keymap({ 'n', 'x', 'o' }, '-', 'g_')

keymap('x', "<", "<gv")
keymap('x', ">", ">gv")

keymap('n', "L", vim.cmd.bnext)
keymap('n', "H", vim.cmd.bprev)
keymap('n', "M", "<cmd>b#<CR>")

-- keymap({ 'x', 'o' }, 'il', ":<C-u>normal! ^vg_<CR>", { silent = true })
-- keymap({ 'x', 'o' }, 'ig', ":<C-u>normal! ggVG<CR>", { silent = true })
keymap({ 'x', 'o' }, 'ig', "al")

keymap('n', "gl", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

keymap('n', "<leader>c", function()
	if vim.fn.getqflist({ winid = 0 }).winid > 0 then vim.cmd.cclose() else vim.cmd.copen() end
end, { desc = "Toggle Quickfix Window" })

-- Smart print
local templates = {
	rust       = 'println!("");<Esc>2hi',
	python     = 'print()<left>',
	lua        = 'print()<left>',
	javascript = 'console.log()<left>',
	go         = 'fmt.Println()<left>',
	c          = [[printf("\n");<Esc>4hi]],
	cpp        = 'std::cout <<  << std::endl;<Esc>13hi',
	tex        = '$$<left>',
	markdown   = '**<left>',
}
local function smart_print()
	local ft = vim.bo.filetype
	return templates[ft] and ("<C-g>u" .. templates[ft]) or ""
end
keymap('i', "<C-j>", smart_print, { expr = true })

-- Closing
keymap({ 'n', 'i', 'x' }, "<C-z>", vim.cmd.wqall)
keymap('i', "<C-c>", "<Esc>")
keymap("n", "<C-c>", function()
	vim.cmd.wall()
	if vim.bo.filetype == "help" or vim.bo.filetype == "netrw" or vim.bo.filetype == "pager" then
		vim.cmd.bdelete()
	else
		require("mini.bufremove").delete()
	end
end)

-- Repeating last repeated macro
keymap('n', "U", function()
	local reg = vim.fn.reg_recorded()
	return reg == '' and '' or ('@' .. reg)
end, { expr = true })
keymap('x', "U", function()
	if vim.fn.mode() == 'V' then return ':normal! @' .. vim.fn.reg_recorded() .. '<CR>' end
	return 'U'
end, { silent = true, expr = true })

-- Smart move
local function smart_move(motion)
	return function()
		if vim.fn.reg_recording() ~= '' or vim.fn.reg_executing() ~= '' then return motion end
		if vim.v.count > 1 then return "m'" .. vim.v.count .. motion end
		return vim.v.count == 0 and ('g' .. motion) or motion
	end
end
keymap({ 'n', 'x' }, 'j', smart_move('j'), { expr = true })
keymap({ 'n', 'x' }, 'k', smart_move('k'), { expr = true })

keymap({ 'n', 'x' }, "<C-j>", "gj")
keymap({ 'n', 'x' }, "<C-k>", "gk")
