-- [[ Center the currently focused buffer to prevent neck pain ]]

vim.pack.add({
  "https://github.com/shortcuts/no-neck-pain.nvim",
}, { load = true })

require("no-neck-pain").setup {}

vim.keymap.set("n", "<leader>nt", "<cmd>NoNeckPain<CR>", { desc = "[T]oggle No Neck Pain" })
vim.keymap.set("n", "<leader>nl", "<cmd>NoNeckPainToggleLeftSide<CR>", { desc = "Toggle [L]eft side buffer" })
vim.keymap.set("n", "<leader>nr", "<cmd>NoNeckPainToggleRightSide<CR>", { desc = "Toggle [R]ight side buffer" })
vim.keymap.set("n", "<leader>n=", "<cmd>NoNeckPainWidthUp<CR>", { desc = "Increase width (+5)" })
vim.keymap.set("n", "<leader>n-", "<cmd>NoNeckPainWidthDown<CR>", { desc = "Decrease width (-5)" })
