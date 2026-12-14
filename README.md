# Hollow plugin template

Start a [Hollow] plugin with a working keybind, LuaLS completions, and tests.

## Try it

Add it to the `plugins` list in your Hollow `init.lua`:

```lua
local hollow = require("hollow")

hollow.plugins.setup({
  plugins = {
    {
      "sudo-tee/hollow-plugin-template",
      opts = { message = "Hello from Hollow!" },
    },
  },
})
```

Reload the config.
Press your Hollow leader followed by `h`, `i` to see the greeting.
Use `opts.key` to change the binding.

## Start your own plugin

1. Use **Use this template** on GitHub, or copy the files into a new Git repo.
2. Rename `lua/hollow-plugin-template/` to the new repo name.
   Update the module name in `spec/greeting_spec.lua`.
   Hollow calls `setup(opts)` on the module matching the checkout directory.
3. Replace the greeting and update the tests, README, and license.
4. For local development, set the plugin spec to your checkout's absolute path.
5. After publishing, users add `"your-account/your-repo"` to `plugins`.

See the [plugin guide] for loader details and the [Lua API reference] for APIs.

## Editor and tests

Run `sh scripts/fetch-types.sh` to fetch the `v0.4.2` annotations into `types/`.
Pass a different Hollow tag as the first argument to target another release.
You can also copy `types/hollow.lua` from a matching Hollow checkout.
Open the repo in an editor with LuaLS to use the included `.luarc.json`.

Install LuaJIT and [Busted], then run `busted --lua=luajit` from the repo root.
The tests stub `hollow`, so they run without a Hollow binary or display.
GitHub Actions runs the same command on pushes and pull requests.

[Hollow]: https://github.com/sudo-tee/hollow
[plugin guide]: https://github.com/sudo-tee/hollow/blob/main/docs/plugins.md
[Lua API reference]: https://github.com/sudo-tee/hollow/tree/main/docs/reference/lua
[Busted]: https://lunarmodules.github.io/busted/
