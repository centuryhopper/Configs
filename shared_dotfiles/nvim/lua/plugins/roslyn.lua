return {
  -- 1. Add custom Mason registry for Roslyn
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.registries = opts.registries or { "github:mason-org/mason-registry" }
      table.insert(opts.registries, "github:Crashdummyy/mason-registry")
    end,
  },

  -- 2. Configure Roslyn for C# and Razor/Blazor
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    lazy = false, -- Recommended by the author to prevent Razor initialization bugs
    opts = {
      filewatching = "roslyn",
      config = {
        settings = {
          ["csharp|inlay_hints"] = {
            csharp_enable_inlay_hints_for_implicit_object_creation = true,
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
          },
          ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = true,
          },
        },
      },
    },
  },

  -- 3. Ensure Treesitter parses Razor syntax properly
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "c_sharp", "razor", "html", "css" })
    end,
  },
}
