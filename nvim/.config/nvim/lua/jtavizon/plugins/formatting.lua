return {
    "stevearc/conform.nvim",
    lazy = true,
    event = { "BufReadPre", "BufNewFile" }, -- to disable, comment this out
    config = function()
        local conform = require("conform")

        local function repository_name(bufnr)
            local filename = vim.api.nvim_buf_get_name(bufnr)
            local root = filename ~= "" and vim.fs.root(filename, ".git") or nil
            return root and vim.fs.basename(root) or nil
        end

        -- A file's LaTeX project: the nearest folder upward with latexindent.yaml, or
        -- latex/latexindent.yaml, the same lookup as the report-writing checker's --root.
        local function latex_project(filename)
            for dir in vim.fs.parents(filename) do
                for _, candidate in ipairs({ dir .. "/latexindent.yaml", dir .. "/latex/latexindent.yaml" }) do
                    if vim.uv.fs_stat(candidate) then
                        return dir, candidate
                    end
                end
                if dir == vim.env.HOME then
                    return nil
                end
            end
        end
        local scientific_agents = vim.fn.expand("~/.agents/scientific-agents")
        local latexindent_template = scientific_agents .. "/docs/guide/latexindent.yaml"
        local report_checker = scientific_agents .. "/skills/report-writing/scripts/check_report_sources.py"

        local function format_options(bufnr, on_save)
            local exclude_filetypes = { "help", "alpha", "dashboard", "lazy", "mason" }
            local filetype = vim.bo[bufnr].filetype
            if vim.tbl_contains(exclude_filetypes, filetype) then
                return
            end

            local repository = repository_name(bufnr)
            if repository == "TopCPToolkit" then
                if vim.tbl_contains({ "c", "cpp", "objc", "objcpp", "cuda" }, filetype) then
                    return { timeout_ms = 1000, formatters = {}, lsp_format = "prefer" }
                elseif filetype == "python" then
                    return { timeout_ms = 1000, formatters = { "black" }, lsp_format = "never" }
                end

                return { timeout_ms = 1000, formatters = {}, lsp_format = "never", quiet = true }
            elseif repository == "fastframes" then
                return { timeout_ms = 1000, formatters = {}, lsp_format = "never", quiet = true }
            end

            if filetype == "tex" then
                -- Rewrap on save only where the project has latexindent settings, so other
                -- people's LaTeX is not reformatted. latexindent takes about 0.5 s per 1000 lines.
                if on_save and not latex_project(vim.api.nvim_buf_get_name(bufnr)) then
                    return
                end
                -- Never fall back to texlab, which runs latexindent without the checks.
                return { timeout_ms = 5000, lsp_format = "never" }
            end
            return { timeout_ms = 1000, lsp_format = "fallback" }
        end

        -- Format LaTeX through the report-writing checker, so the editor and agents
        -- apply the same settings and refuse the same unsafe changes (the buffer is
        -- left as is and the reason reported). Outside a project the template applies.
        local function checker_args(_, ctx)
            local root, settings = latex_project(ctx.filename)
            return {
                report_checker,
                "--root",
                root or vim.fs.dirname(ctx.filename),
                "--latexindent-config",
                settings or latexindent_template,
                "--format-stdin",
            }
        end

        conform.setup({
            formatters_by_ft = {
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                lua = { "stylua" },
                python = { "isort", "black" },
                tex = { "latexindent" },
            },
            formatters = {
                latexindent = {
                    command = "python3",
                    stdin = true,
                    args = checker_args,
                    range_args = function(self, ctx)
                        local range = ctx.range.start[1] .. "-" .. ctx.range["end"][1]
                        return vim.list_extend(checker_args(self, ctx), { "--lines", range })
                    end,
                    condition = function()
                        return vim.uv.fs_stat(report_checker) ~= nil
                    end,
                },
            },
            format_on_save = function(bufnr)
                return format_options(bufnr, true)
            end,
        })

        -- gq in LaTeX formats the lines through the checker, so it wraps like the
        -- formatter and never pulls the next line into a trailing comment. gw still
        -- uses Vim's built-in wrapping.
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserLatexFormatexpr", {}),
            pattern = "tex",
            callback = function(ev)
                vim.bo[ev.buf].formatexpr = "v:lua.require'conform'.formatexpr({'timeout_ms': 5000})"
            end,
        })

        vim.keymap.set({ "n", "v" }, "<leader>mp", function()
            local options = format_options(0)
            if not options then
                return
            end
            options.async = false
            conform.format(options)
        end, { desc = "Format file or range (in visual mode)" })
    end,
}
