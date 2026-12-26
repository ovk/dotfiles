return {
    'nvim-lualine/lualine.nvim',

    lazy = false,

    dependencies = { 'nvim-tree/nvim-web-devicons' },

    opts = {
        options = {
            theme = 'catppuccin-nvim',
            component_separators = { left = '', right = '' },
            section_separators = { left = '', right = '' },
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diagnostics' },
            lualine_c = { 'filename' },
            lualine_x = { 'filetype', 'fileformat' },
            lualine_y = { 'progress' },
            lualine_z = { 'location' }
        },
        extensions = { 'nvim-tree', 'aerial', 'trouble', 'nvim-dap-ui', 'mason' },
    },

    config = function(_, opts)
        require('lualine').setup(opts)
    end,
}
