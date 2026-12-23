return {
  settings = {
    Lua = {
      -- Default for ordinary projects; lazydev switches Neovim config to LuaJIT.
      -- Set here, not in ~/.luarc.json, which would make $HOME the project root.
      runtime = { version = 'Lua 5.4' },
      diagnostics = { globals = { 'vim' } },
      telemetry = { enable = false },
    },
  },
}
