describe("greeting plugin", function()
  local plugin, bindings, messages
  local previous_hollow, previous_plugin

  before_each(function()
    previous_hollow = package.loaded.hollow
    previous_plugin = package.loaded["hollow-plugin-template"]
    bindings, messages = {}, {}
    package.loaded.hollow = {
      keymap = {
        set = function(key, handler)
          bindings[key] = handler
        end,
      },
      ui = {
        notify = {
          info = function(message)
            table.insert(messages, message)
          end,
        },
      },
    }
    package.loaded["hollow-plugin-template"] = nil
    plugin = require("hollow-plugin-template")
  end)

  after_each(function()
    package.loaded.hollow = previous_hollow
    package.loaded["hollow-plugin-template"] = previous_plugin
  end)

  it("shows the default greeting when the keybinding is used", function()
    plugin.setup()
    assert.same({}, messages)
    bindings["<leader>hi"]()
    assert.same({ "Hello from your Hollow plugin!" }, messages)
  end)

  it("uses the configured key and message", function()
    plugin.setup({ key = "<leader>hw", message = "Hello world" })
    assert.is_nil(bindings["<leader>hi"])
    bindings["<leader>hw"]()
    assert.same({ "Hello world" }, messages)
  end)
end)
