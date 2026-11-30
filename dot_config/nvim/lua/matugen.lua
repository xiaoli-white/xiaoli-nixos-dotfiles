 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#131316',
    base01 = '#1f1f22',
    base02 = '#2a2a2c',
    base03 = '#909098',
    base04 = '#c6c6ce',
    base05 = '#e4e2e5',
    base06 = '#e4e2e5',
    base07 = '#e4e2e5',
    base08 = '#ffb4ab',
    base09 = '#facdee',
    base0A = '#c3c5d7',
    base0B = '#d0d9ff',
    base0C = '#e5bada',
    base0D = '#bcc5ec',
    base0E = '#c3c5d7',
    base0F = '#e0e1f3',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e4e2e5',          bg = '#131316' })
  hi('TelescopeBorder',         { fg = '#909098',             bg = '#131316' })
  hi('TelescopePromptNormal',   { fg = '#e4e2e5',          bg = '#131316' })
  hi('TelescopePromptBorder',   { fg = '#909098',             bg = '#131316' })
  hi('TelescopePromptPrefix',   { fg = '#d0d9ff',             bg = '#131316' })
  hi('TelescopePromptCounter',  { fg = '#c6c6ce',  bg = '#131316' })
  hi('TelescopePromptTitle',    { fg = '#131316',             bg = '#d0d9ff' })
  hi('TelescopePreviewTitle',   { fg = '#131316',             bg = '#c3c5d7' })
  hi('TelescopeResultsTitle',   { fg = '#131316',             bg = '#facdee' })
  hi('TelescopeSelection',      { fg = '#e4e2e5',          bg = '#2a2a2c' })
  hi('TelescopeSelectionCaret', { fg = '#d0d9ff',             bg = '#2a2a2c' })
  hi('TelescopeMatching',       { fg = '#d0d9ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e4e2e5',          bg = '#131316' })
  hi('MiniPickBorder',         { fg = '#909098',             bg = '#131316' })
  hi('MiniPickPrompt',   { fg = '#e4e2e5',          bg = '#131316' })
  hi('MiniPickPromptPrefix',   { fg = '#d0d9ff',             bg = '#131316' })
  hi('MiniPickBorderText',    { fg = '#131316',             bg = '#d0d9ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e4e2e5',          bg = '#2a2a2c' })
  hi('MiniPickPromptCaret', { fg = '#d0d9ff',             bg = '#2a2a2c' })
  hi('MiniPickMatchRanges',       { fg = '#d0d9ff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
