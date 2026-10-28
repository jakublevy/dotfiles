return {
    'nvim-mini/mini.icons',
    lazy = false,
    config = function()
        require('mini.icons').setup()

        -- ensure compatibility with web devicons
        MiniIcons.mock_nvim_web_devicons()
    end
}
