-- This should be nested from in a "/ftplugin" dir
local jdtls = require("jdtls")

local root_dir = jdtls.setup.find_root({
    ".git",
    "mvnw",
    "pom.xml",
})

if not root_dir then
    return
end

local workspace_dir = vim.fn.stdpath("data")
    .. "/jdtls-workspaces/"
    .. vim.fn.sha256(root_dir)

jdtls.start_or_attach({
    cmd = { "jdtls" },

    root_dir = root_dir,

    settings = {
        java = {
            maven = {
                downloadSources = true,
            },
            eclipse = {
                downloadSources = true,
            },
        },
    },

    init_options = {
        bundles = {},
    },

    -- Keep a separate index for each project.
    -- The workspace argument is passed below.
    cmd = {
        "jdtls",
        "-data",
        workspace_dir,
    },
})
