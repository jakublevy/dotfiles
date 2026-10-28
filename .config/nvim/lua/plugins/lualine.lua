return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-mini/mini.icons' },
    config = function()
        require('lualine').setup({
            sections = {
                lualine_c = {
                      {
                        'filename',
                        file_status = true,     -- Displays file status (readonly status, modified status)
                        newfile_status = false, -- Display new file status (new file means no write after created)
                        path = 1,               -- 0: Just the filename
                                                -- 1: Relative path (falls back to absolute if outside cwd)
                                                -- 2: Absolute path
                                                -- 3: Absolute path, with tilde as the home directory
                                                -- 4: Filename and parent dir, with tilde as the home directory

                        shorting_target = 40,   -- Shortens path to leave 40 spaces in the window for other components
                      }
                },
                lualine_x = {
                    'lsp_status', 'encoding', 'fileformat', 'filetype'
                }
            }
        })
    end
}

