local is_darwin = vim.uv.os_uname().sysname == "Darwin"

return {
  settings = {
    nixd = {
      nixpkgs = { expr = "import <nixpkgs> { }" },
      formatting = { command = { "nixfmt" } },
      options = is_darwin
          and {
            home_manager = {
              expr = '(builtins.getFlake (builtins.getEnv "NH_FLAKE")).darwinConfigurations.M4.options.home-manager.users.type.getSubOptions []',
            },
            darwin = {
              expr = '(builtins.getFlake (builtins.getEnv "NH_FLAKE")).darwinConfigurations.M4.options',
            },
          }
        or {
          home_manager = {
            expr = '(builtins.getFlake (builtins.getEnv "NH_FLAKE")).homeConfigurations."xuantho573@optiplex-arch".options',
          },
          system_manager = {
            expr = '(builtins.getFlake (builtins.getEnv "NH_FLAKE")).systemConfigs.optiplex-arch.options',
          },
        },
    },
  },
}
