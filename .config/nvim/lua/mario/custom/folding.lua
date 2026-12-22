-- Set general options
vim.o.foldenable = false
vim.o.foldtext = "v:lua.CustomFoldText()"

-- Set window options
vim.wo.foldmethod = "expr"
vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

local function highlighted_text(lnum, text, offset)
  offset = offset or 0
  local row = lnum - 1
  local spans, boundaries = {}, { 0, #text }

  for index, capture in ipairs(vim.treesitter.get_captures(0, row)) do
    if not capture.capture:match("^_") then
      local metadata = capture.metadata[capture.id] or {}
      local start_row, start_col, end_row, end_col = capture.row, capture.col, capture.end_row, capture.end_col
      if metadata.range then
        local range = metadata.range
        start_row, start_col = range[1], range[2]
        local end_index = #range == 6 and 4 or 3
        end_row, end_col = range[end_index], range[end_index + 1]
      elseif metadata.offset then
        start_row, start_col = start_row + metadata.offset[1], start_col + metadata.offset[2]
        end_row, end_col = end_row + metadata.offset[3], end_col + metadata.offset[4]
      end

      local first = start_row < row and 0 or start_col - offset
      local last = end_row > row and #text or end_col - offset
      first, last = math.max(0, first), math.min(#text, last)
      if start_row <= row and end_row >= row and first < last then
        spans[#spans + 1] = {
          first = first,
          last = last,
          group = "@" .. capture.capture .. "." .. capture.lang,
          priority = tonumber(capture.metadata.priority or metadata.priority) or vim.hl.priorities.treesitter,
          index = index,
        }
        boundaries[#boundaries + 1], boundaries[#boundaries + 2] = first, last
      end
    end
  end

  table.sort(boundaries)
  table.sort(spans, function(a, b)
    if a.priority == b.priority then
      return a.index < b.index
    end
    return a.priority < b.priority
  end)

  local chunks = {}
  for i = 2, #boundaries do
    local first, last = boundaries[i - 1], boundaries[i]
    if first < last then
      local groups = { "Folded" }
      for _, span in ipairs(spans) do
        if span.first <= first and span.last >= last then
          groups[#groups + 1] = span.group
        end
      end
      chunks[#chunks + 1] = { text:sub(first + 1, last), groups }
    end
  end
  return chunks
end

function CustomFoldText()
  local start = vim.fn.nextnonblank(vim.v.foldstart)
  if start == 0 or start > vim.v.foldend then
    start = vim.v.foldstart
  end

  local line = vim.fn.getline(start):gsub("%s+$", "")
  local chunks = highlighted_text(start, line)
  local closing_line = vim.fn.getline(vim.v.foldend)
  local closing = vim.trim(closing_line)
  if
    start < vim.v.foldend
    and (closing:match("^[%}%]%)%;,]+$") or closing:match("^end[%s%}%]%)%;,]*$") or closing:match("^</[%w:_%.%-]+>$"))
  then
    line = line .. " ... " .. closing
    chunks[#chunks + 1] = { " ... ", "Folded" }
    vim.list_extend(chunks, highlighted_text(vim.v.foldend, closing, closing_line:find("%S") - 1))
  else
    line = line .. " ..."
    chunks[#chunks + 1] = { " ...", "Folded" }
  end

  local foldSize = 1 + vim.v.foldend - vim.v.foldstart
  local info = " 󰁂 " .. foldSize .. " line(s) | " .. vim.v.foldlevel .. " level(s) "
  local width = vim.fn.winwidth(0) - vim.fn.getwininfo(vim.api.nvim_get_current_win())[1].textoff
  local padding = math.max(1, width - vim.fn.strdisplaywidth(line .. info))
  chunks[#chunks + 1] = { string.rep(" ", padding) .. info, "Folded" }
  return chunks
end
