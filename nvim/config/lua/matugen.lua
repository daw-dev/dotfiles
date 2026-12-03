 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#291514',
    base01 = '#371c1b',
    base02 = '#452321',
    base03 = '#716361',
    base04 = '#b6afaf',
    base05 = '#f3f2f2',
    base06 = '#f3f2f2',
    base07 = '#f3f2f2',
    base08 = '#bd5853',
    base09 = '#c7cc66',
    base0A = '#d69f5c',
    base0B = '#e46d67',
    base0C = '#e5e996',
    base0D = '#ec9793',
    base0E = '#e9c396',
    base0F = '#f4dbbe',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f2',          bg = '#291514' })
  hi('TelescopeBorder',         { fg = '#716361',             bg = '#291514' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f2',          bg = '#291514' })
  hi('TelescopePromptBorder',   { fg = '#716361',             bg = '#291514' })
  hi('TelescopePromptPrefix',   { fg = '#e46d67',             bg = '#291514' })
  hi('TelescopePromptCounter',  { fg = '#b6afaf',  bg = '#291514' })
  hi('TelescopePromptTitle',    { fg = '#291514',             bg = '#e46d67' })
  hi('TelescopePreviewTitle',   { fg = '#291514',             bg = '#d69f5c' })
  hi('TelescopeResultsTitle',   { fg = '#291514',             bg = '#c7cc66' })
  hi('TelescopeSelection',      { fg = '#f3f2f2',          bg = '#452321' })
  hi('TelescopeSelectionCaret', { fg = '#e46d67',             bg = '#452321' })
  hi('TelescopeMatching',       { fg = '#e46d67',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f2',          bg = '#291514' })
  hi('MiniPickBorder',         { fg = '#716361',             bg = '#291514' })
  hi('MiniPickPrompt',   { fg = '#f3f2f2',          bg = '#291514' })
  hi('MiniPickPromptPrefix',   { fg = '#e46d67',             bg = '#291514' })
  hi('MiniPickBorderText',    { fg = '#291514',             bg = '#e46d67' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f2',          bg = '#452321' })
  hi('MiniPickPromptCaret', { fg = '#e46d67',             bg = '#452321' })
  hi('MiniPickMatchRanges',       { fg = '#e46d67',             bold = true })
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
