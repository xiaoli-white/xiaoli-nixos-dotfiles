 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#0c141b',
    base01 = '#182127',
    base02 = '#232b32',
    base03 = '#8293a2',
    base04 = '#b7c9d9',
    base05 = '#dbe3ed',
    base06 = '#dbe3ed',
    base07 = '#dbe3ed',
    base08 = '#ffb4ab',
    base09 = '#95cdf8',
    base0A = '#80d5cf',
    base0B = '#4edad3',
    base0C = '#95cdf8',
    base0D = '#4edad3',
    base0E = '#80d5cf',
    base0F = '#9df1eb',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#dbe3ed',          bg = '#0c141b' })
  hi('TelescopeBorder',         { fg = '#8293a2',             bg = '#0c141b' })
  hi('TelescopePromptNormal',   { fg = '#dbe3ed',          bg = '#0c141b' })
  hi('TelescopePromptBorder',   { fg = '#8293a2',             bg = '#0c141b' })
  hi('TelescopePromptPrefix',   { fg = '#4edad3',             bg = '#0c141b' })
  hi('TelescopePromptCounter',  { fg = '#b7c9d9',  bg = '#0c141b' })
  hi('TelescopePromptTitle',    { fg = '#0c141b',             bg = '#4edad3' })
  hi('TelescopePreviewTitle',   { fg = '#0c141b',             bg = '#80d5cf' })
  hi('TelescopeResultsTitle',   { fg = '#0c141b',             bg = '#95cdf8' })
  hi('TelescopeSelection',      { fg = '#dbe3ed',          bg = '#232b32' })
  hi('TelescopeSelectionCaret', { fg = '#4edad3',             bg = '#232b32' })
  hi('TelescopeMatching',       { fg = '#4edad3',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#dbe3ed',          bg = '#0c141b' })
  hi('MiniPickBorder',         { fg = '#8293a2',             bg = '#0c141b' })
  hi('MiniPickPrompt',   { fg = '#dbe3ed',          bg = '#0c141b' })
  hi('MiniPickPromptPrefix',   { fg = '#4edad3',             bg = '#0c141b' })
  hi('MiniPickBorderText',    { fg = '#0c141b',             bg = '#4edad3' })
  hi('MiniPickMatchCurrent',      { fg = '#dbe3ed',          bg = '#232b32' })
  hi('MiniPickPromptCaret', { fg = '#4edad3',             bg = '#232b32' })
  hi('MiniPickMatchRanges',       { fg = '#4edad3',             bold = true })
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
