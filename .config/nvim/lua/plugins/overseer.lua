return {
    'stevearc/overseer.nvim',
    config = function()
        require('overseer').setup({
            disable_template_modules = {
                --'overseer.template.make',
            },
        })
    end
}
