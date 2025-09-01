local builtin = require('telescope.builtin')
vim.api.nvim_set_keymap('n', '<leader>f', "<cmd>lua require'telescope.builtin'.find_files({find_command={'rg','--files','--hidden'}})<cr>", { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>gf', builtin.git_files, { desc = 'Telescope find only git files' })
vim.keymap.set('n', '<leader>ps', function()
	builtin.grep_string({ search = vim.fn.input('Find word > ') });
end, { desc = 'Telescope find word' })

