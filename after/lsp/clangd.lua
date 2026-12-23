-- On macOS use Apple's clangd: nixpkgs' one cannot parse the C++ standard headers.
-- Drop the dev shell's SDK variables, or it loses its own headers too.
-- --query-driver lets it ask the compiler named in compile_commands.json (e.g. a
-- nix clang) for include paths, so nix-provided libraries resolve.
local apple_clangd = '/Library/Developer/CommandLineTools/usr/bin/clangd'
local query_driver = '--query-driver=/nix/store/*/bin/*,/usr/bin/*'

return {
  cmd = vim.uv.fs_stat(apple_clangd)
      and { '/usr/bin/env', '-u', 'SDKROOT', '-u', 'DEVELOPER_DIR', apple_clangd, query_driver }
      or { 'clangd', query_driver },
  capabilities = {
    offsetEncoding = { 'utf-16' },
  },
}
