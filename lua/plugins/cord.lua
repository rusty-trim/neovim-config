return {
  'vyfor/cord.nvim',
  build = ':Cord update',
  opts = {
    enabled = true,
    log_level = vim.log.levels.OFF,

    -- Editor branding & Icon customization
    editor = {
      client = 'neovim',
      tooltip = 'The Superior Text Editor',
      icon = nil,
    },

    -- Visual themes & Display logic
    display = {
      theme = 'catppuccin', -- Choices: 'default', 'atom', 'catppuccin', 'minecraft', 'void', 'classic'
      flavor = 'dark',     -- Options: 'dark', 'light', 'accent'
      view = 'full',       -- Shows both editor & language/file icon
      swap_fields = false,
      swap_icons = false,
    },

    -- NOTE: Discord API limits timestamp updates; disable reset to prevent breaking
    timestamp = {
      enabled = true,
      reset_on_idle = false,
      reset_on_change = false,
      shared = false,
    },

    -- Idle Status handling
    idle = {
      enabled = true,
      timeout = 300000, -- 5 minutes in milliseconds
      show_status = true,
      ignore_focus = true,
      unidle_on_focus = true,
      smart_idle = true, -- Synchronizes idle states across multiple Neovim instances
      details = 'Idling...',
      state = nil,
      tooltip = '💤 Away from Editor',
      icon = nil,
    },

    -- Dynamic Text Formatting
    text = {
      workspace = function(opts)
        return 'In ' .. opts.workspace
      end,
      editing = function(opts)
        return 'Editing ' .. opts.filename
      end,
      viewing = function(opts)
        return 'Viewing ' .. opts.filename
      end,
      file_browser = function(opts)
        return 'Browsing files in ' .. opts.name
      end,
      plugin_manager = function(opts)
        return 'Managing plugins in ' .. opts.name
      end,
      lsp = function(opts)
        return 'Configuring LSP in ' .. opts.name
      end,
      docs = function(opts)
        return 'Reading ' .. opts.name
      end,
      vcs = function(opts)
        return 'Committing changes in ' .. opts.name
      end,
      notes = function(opts)
        return 'Taking notes in ' .. opts.name
      end,
      debug = function(opts)
        return 'Debugging in ' .. opts.name
      end,
      test = function(opts)
        return 'Testing in ' .. opts.name
      end,
      diagnostics = function(opts)
        local diagnostics_count = #vim.diagnostic.get(vim.api.nvim_get_current_buf())
        if diagnostics_count > 0 then
          return string.format('Fixing %d issue%s in %s', diagnostics_count, diagnostics_count > 1 and 's' or '', opts.name)
        end
        return true -- Retain previous state if no diagnostics
      end,
      terminal = function(opts)
        return 'Running commands in ' .. opts.name
      end,
      dashboard = 'Home',
    },

    -- Interactive Buttons (Dynamically Links Git Repo if available)
    buttons = {
      {
        label = function(opts)
          return opts.repo_url and 'View Repository' or 'Neovim Editor'
        end,
        url = function(opts)
          return opts.repo_url or 'https://neovim.io'
        end,
      },
    },

    -- Custom Asset Overrides
    assets = {
      -- Filetype overrides
      ['.rs'] = {
        icon = 'rust',
        tooltip = 'Rust',
      },
    },

    -- Advanced Workspace & Performance Settings
    advanced = {
      plugin = {
        autocmds = true,
        cursor_update = 'on_hold',
        match_in_mappings = true,
        debounce = {
          delay = 50,
          interval = 750,
        },
      },
      server = {
        update = 'fetch',
        timeout = 300000,
      },
      workspace = {
        root_markers = {
          '.git',
          'Makefile',
          'package.json',
          'Cargo.toml',
          'go.mod',
          'CMakeLists.txt',
        },
        limit_to_cwd = false,
      },
    },
  },
}
