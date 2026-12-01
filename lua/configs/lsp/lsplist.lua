-- import cmp-nvim-lsp plugin
local cmp_nvim_lsp = require("cmp_nvim_lsp")

-- used to enable autocompletion (umm)
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Set Fold Capabilities
capabilities.textDocument.foldingRange = {
    dynamicRegistration = false,
    lineFoldingOnly = true
}

-- Global defaults inherited by all LSP configs (including manually started ones)
vim.lsp.config('*', {
    capabilities = capabilities,
    flags = {
        debounce_text_changes = 300,
    },
})

-- Lazy factory functions so unused servers (e.g. lua_ls, astro, yamlls) do not
-- evaluate runtime queries or path expansions unless actually enabled.
local servers_config = {
    -- Webdev Language Servers
    html = function()
        return {
            filetypes = { "html", "php", "blade", "htmlhugo" },
            init_options = {
                provideFormatter = true
            },
            settings = {
                suggest = {
                    paths = false, -- Disable path autocomplete
                },
            },
        }
    end,
    eslint = function()
        return {
            autostart = false,
        }
    end,
    cssls = function()
        return {
            filetypes = { "css", "less" },
        }
    end,
    tailwindcss = function()
        return {
            filetypes = { "html", "php", "blade", "htmlhugo", "astro" },
            settings = {
                tailwindCSS = {
                    classAttributes = { "class", "className", "class:list", "classList", "ngClass" },
                    includeLanguages = {
                        eelixir = "html-eex",
                        elixir = "phoenix-heex",
                        eruby = "erb",
                        heex = "phoenix-heex",
                        htmlangular = "html",
                        templ = "html",
                        htmlhugo = "html"
                    },
                    validate = true,
                    colorDecorators = false,
                    hovers = false,
                    suggestions = true, -- Tetap nyalakan autocomplete
                }
            }
        }
    end,
    astro = function()
        return {
            autostart = false,
            flags = {
                debounce_text_changes = 1000,
            },
            init_options = {
                typescript = {
                    tsdk = (vim.env.HOME or vim.uv.os_homedir()) ..
                        '/.local/share/pnpm/global/5/node_modules/typescript/lib'
                }
            }
        }
    end,
    svelte = function()
        return {
            flags = {
                debounce_text_changes = 1000,
            },
            on_attach = function(client, bufnr)
                client.server_capabilities.semanticTokensProvider = nil
            end,
        }
    end,
    intelephense = function()
        return {
            settings = {
                intelephense = {
                    stubs = {
                        "bcmath", "bz2", "calendar", "Core", "curl", "date", "dba", "dom", "enchant", "fileinfo", "filter",
                        "ftp", "gd", "gettext", "hash", "iconv", "imap", "intl", "json", "ldap", "libxml", "mbstring",
                        "mcrypt", "mysql", "mysqli", "password", "pcntl", "pcre", "PDO", "pdo_mysql", "Phar", "readline",
                        "recode", "Reflection", "regex", "session", "SimpleXML", "soap", "sockets", "sodium", "SPL",
                        "standard", "superglobals", "sysvsem", "sysvshm", "tokenizer", "xml", "xdebug", "xmlreader", "xmlrpc",
                        "xmlwriter", "xsl", "Zend OPcache", "zip", "zlib",
                        "wordpress",
                    },
                }
            }
        }
    end,
    emmet_language_server = function()
        return {
            filetypes = { "astro", "blade", "css", "eruby", "html", "htmldjango", "javascriptreact", "less", "pug", "sass", "scss", "svelte", "typescriptreact", "vue", "htmlangular", "php", "htmlhugo", "markdown" },
        }
    end,
    lua_ls = function()
        return {
            settings = {
                Lua = {
                    runtime = {
                        -- Pastikan path sudah ke runtime Neovim Lua
                        version = 'LuaJIT',
                        path = vim.split(package.path, ';'),
                    },
                    diagnostics = {
                        globals = { 'vim' },
                    },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false, -- agar tidak muncul warning
                    },
                    telemetry = { enable = false },
                },
            },
        }
    end,
    yamlls = function()
        return {
            settings = {
                yaml = {
                    schemas = {
                        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
                        [vim.fn.expand("~/.config/nvim/.schemas/hugo.json")] = {
                            "hugo.yaml",
                            "config.yaml",
                            "config/_default/*.yaml"
                        },
                        [vim.fn.expand("~/.config/nvim/.schemas/sveltia-cms.json")] = {
                            "static/admin/*.yml"
                        },
                    },
                },
            }
        }
    end
}

local ok, servers = pcall(require, "configs.lsp.local_servers")

if not ok then
    servers = {}
end

for _, item in ipairs(servers) do
    local lsp_name, autostart_val

    if type(item) == "table" then
        lsp_name = item[1]
        autostart_val = item[2]
    else
        lsp_name = item
    end

    if autostart_val ~= false then
        local factory = servers_config[lsp_name]
        local config = factory and factory() or {}

        config.capabilities = config.capabilities or capabilities
        config.flags = config.flags or {}
        config.flags.debounce_text_changes = config.flags.debounce_text_changes or 300

        if autostart_val ~= nil then
            config.autostart = autostart_val
        end

        vim.lsp.config[lsp_name] = config

        if config.autostart or config.autostart == nil then
            vim.lsp.enable(lsp_name)
        end
    end
end
