vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function()
    -- g0 do not indent access specifiers in c++
    -- N-s do not indent the contents of the namespace
    vim.opt_local.cinoptions:append("g0,N-s")

    -- do not reindent preprocessor macros to the left
    vim.opt_local.cinkeys:remove("0#")
  end,
})


