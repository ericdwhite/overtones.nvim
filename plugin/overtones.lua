if vim.g.loaded_overtones then
  return
end
vim.g.loaded_overtones = true

vim.api.nvim_create_user_command("Overtones", function()
  require("overtones").setup()
end, {})