return {
  -- Command and arguments to start the Pyright server
  cmd = { 'pyright-langserver', '--stdio' },

  -- Filetypes to automatically attach to
  filetypes = { 'python' },

  -- Root markers to determine the project root
  root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', '.git' },

  -- Specific settings for Pyright
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",  -- can be "off", "basic", or "strict"
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace", -- or "openFilesOnly"
      },
    },
  },
}
