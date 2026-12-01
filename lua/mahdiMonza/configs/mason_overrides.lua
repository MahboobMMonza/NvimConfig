return {
  mason = {
    registries = {
      "github:mason-org/mason-registry",
      "github:mkindberg/ghostty-ls",
    },
  },
  mason_lspconfig = {
    ensure_installed = {
      "basedpyright",
      "lua_ls",
      "gopls",
      "tsc",
      "tailwindcss",
      "eslint",
      "jdtls",
      "rust_analyzer",
      "mpls",
      "bashls",
      "shuck",
    },
    automatic_enable = {
      exclude = { "jdtls", "rust_analyzer" },
    },
  },
  mason_tool_installer = {
    ensure_installed = {
      "prettierd",
      "stylua",
      "shfmt",
      "clang-format",
      "ruff",
      "gofumpt",
      "golangci-lint",
      "delve",
      "codelldb",
      "cpptools",
      "debugpy",
      "ghostty-ls",
    },
  },
}
