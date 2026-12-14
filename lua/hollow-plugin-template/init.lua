local hollow = require("hollow")
local M = {}

---@class HollowPluginTemplateOpts
---@field message? string Message shown by the greeting keybinding.
---@field key? string Hollow key chord for the greeting.

---@param opts? HollowPluginTemplateOpts
function M.setup(opts)
  opts = opts or {}
  local message = opts.message or "Hello from your Hollow plugin!"
  hollow.keymap.set(opts.key or "<leader>hi", function()
    hollow.ui.notify.info(message, { ttl = 1500 })
  end, { desc = "Show a greeting" })
end

return M
