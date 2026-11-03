return {
    -- {
    --     "lukas-reineke/indent-blankline.nvim",
    --     main = "ibl",
    --     ---@module "ibl"
    --     ---@type ibl.config
    --     opts = {},
    -- },
    {
        "shellRaining/hlchunk.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("hlchunk").setup({
                indent = {
                    enable = true,
                    chars = {
                        "┊",
                    },
                    style = {
                        vim.fn.synIDattr(vim.fn.synIDtrans(vim.fn.hlID("Whitespace")), "fg", "gui"),
                    },
                },
                blank = {
                    -- enable = true,
                    chars = {
                        " ",
                    },
                    style = {
                        { bg = "#434437" },
                        { bg = "#2f4440" },
                        { bg = "#433054" },
                        { bg = "#284251" },
                    },
                },
            })
        end
    },
}
