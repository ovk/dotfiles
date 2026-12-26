return {
    'saghen/blink.cmp',

    lazy = false,

    version = 'v1.10.2',

    opts = {
        keymap = {
            preset = 'default',

            ['<CR>'] = { 'accept', 'fallback' },
        },

        completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 500 },
            ghost_text = { enabled = false },
        },

        appearance = {
            nerd_font_variant = 'mono'
        },

        signature = { enabled = true },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
    },

    opts_extend = { 'sources.default' }
}
