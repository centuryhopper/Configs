return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")

      dap.adapters.coreclr = {
        type = "executable",
        command = vim.fn.exepath("netcoredbg"),
        args = { "--interpreter=vscode" },
      }

      -- Finds bin/Debug/<tfm>/<ProjectName>.dll for the project in the current folder
      local function find_dll()
        local cwd = vim.fn.getcwd()
        local proj = vim.fn.fnamemodify(vim.fn.glob(cwd .. "/*.csproj"), ":t:r")
        local dll = vim.fn.glob(cwd .. "/bin/Debug/*/" .. proj .. ".dll")
        if dll ~= "" then
          return dll
        end
        return vim.fn.input("Path to dll: ", cwd .. "/bin/Debug/", "file")
      end

      dap.configurations.cs = {
        {
          type = "coreclr",
          name = "Launch Web API",
          request = "launch",
          program = function()
            vim.fn.system("dotnet build -c Debug") -- build before every debug run
            return find_dll()
          end,
          cwd = "${workspaceFolder}",
          env = {
            ASPNETCORE_ENVIRONMENT = "Development", -- needed for user-secrets + appsettings.Development.json
            ASPNETCORE_URLS = "http://localhost:5000",
          },
        },
        {
          type = "coreclr",
          name = "Attach to running process",
          request = "attach",
          processId = require("dap.utils").pick_process,
        },
      }
    end,
  },
}
