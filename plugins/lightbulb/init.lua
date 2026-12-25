-- BASED ON: https://github.com/kosayoda/nvim-lightbulb (MIT)

local LIGHTBULB_GROUP = "lightbulb"
local LIGHTBULB_SIGN = "LightBulbSign"

local M = {}

M.setup = function()
  if vim.tbl_isempty(vim.fn.sign_getdefined(LIGHTBULB_SIGN)) then
    vim.fn.sign_define(LIGHTBULB_SIGN, { text = "", texthl = "DiagnosticInfo" })
  end

  vim.api.nvim_create_augroup(LIGHTBULB_GROUP, { clear = true })
  vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
    group = LIGHTBULB_GROUP,
    callback = function(args)
      M.request_code_actions(args.buf)
    end,
  })

  vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
    group = LIGHTBULB_GROUP,
    callback = function(args)
      M.clear_lightbulb(args.buf)
    end,
  })
end

M.request_code_actions = function(buf)
  if vim.tbl_isempty(vim.lsp.get_clients({ bufnr = buf, method = "textDocument/codeAction" })) then
    return
  end

  local win = vim.api.nvim_get_current_win()
  local lnum = vim.api.nvim_win_get_cursor(win)[1] - 1

  -- servers expect their own LSP diagnostics, stored by nvim in user_data.lsp
  local diagnostics = {}
  for _, diagnostic in ipairs(vim.diagnostic.get(buf, { lnum = lnum })) do
    local lsp_diagnostic = vim.tbl_get(diagnostic, "user_data", "lsp")
    if lsp_diagnostic then
      table.insert(diagnostics, lsp_diagnostic)
    end
  end

  local function make_params(client)
    local params = vim.lsp.util.make_range_params(win, client.offset_encoding)
    ---@diagnostic disable-next-line: inject-field
    params.context = {
      diagnostics = diagnostics,
      only = { "quickfix" }, -- https://microsoft.github.io/language-server-protocol/specifications/lsp/3.17/specification/#codeActionKind
    }
    return params
  end

  -- by receiving all requests at once we prevent one server response to override the other
  vim.lsp.buf_request_all(buf, "textDocument/codeAction", make_params, function(responses)
    M.handle_lightbulb(responses, lnum + 1, buf)
  end)
end

M.handle_lightbulb = function(responses, line, buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end

  local has_actions = false
  for _, resp in pairs(responses) do
    if resp.result and not vim.tbl_isempty(resp.result) then
      has_actions = true
      break
    end
  end

  if not has_actions then
    M.clear_lightbulb(buf)
    return
  end

  -- Avoid redrawing lightbulb if the code action line did not change
  if vim.b[buf].lightbulb_line ~= line then
    M.clear_lightbulb(buf)
    vim.fn.sign_place(line, LIGHTBULB_GROUP, LIGHTBULB_SIGN, buf, { lnum = line, priority = 10 })
    vim.b[buf].lightbulb_line = line
  end
end

M.clear_lightbulb = function(buf)
  if vim.b[buf].lightbulb_line then
    vim.fn.sign_unplace(LIGHTBULB_GROUP, { id = vim.b[buf].lightbulb_line, buffer = buf })
    vim.b[buf].lightbulb_line = nil
  end
end

return M
