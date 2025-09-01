function move_text(dir)
    local line_count = vim.fn.line("'>") - vim.fn.line("'<") + 1
    return ('d' .. dir .. 'PV' .. line_count .. 'j')
end

