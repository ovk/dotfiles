return {
    'nvim-treesitter/nvim-treesitter',

    branch = 'main',

    lazy = false,

    build = ':TSUpdate',

    config = function()
        require('nvim-treesitter').install({
            'c', 'cpp', 'java', 'go', 'python', 'haskell', 'lua',
            'javascript', 'typescript', 'tsx', 'rust', 'bash', 'fish',
            'html', 'css', 'json', 'yaml', 'hcl', 'markdown',
            'markdown_inline', 'dockerfile', 'terraform', 'make', 'cmake',
        })
    end,

    init = function()
        vim.api.nvim_create_autocmd('FileType', {

            group = vim.api.nvim_create_augroup('TreesitterSetup', { clear = true }),

            callback = function(args)
                local ft = vim.bo[args.buf].filetype
                local lang = vim.treesitter.language.get_lang(ft) or ft

                if vim.treesitter.language.add(lang) then
                    vim.treesitter.start(args.buf, lang)
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
