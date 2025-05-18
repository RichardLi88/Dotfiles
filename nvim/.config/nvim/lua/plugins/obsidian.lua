return {
    'epwalsh/obsidian.nvim',
    version = '*', -- recommended, use latest release instead of latest commit
    lazy = true,
    ft = 'markdown',
    -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
    -- event = {
    --     -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
    --     -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
    --     -- refer to `:h file-pattern` for more examples
    --     'BufReadPre ~/Notes/*.md',
    --     'BufNewFile ~/Notes/*.md',
    -- },
    dependencies = {
        -- Required.
        'nvim-lua/plenary.nvim',

        -- see below for full list of optional dependencies 👇
    },
    opts = {
        workspaces = {
            {
                name = 'Notes',
                path = '~/Obsidian/',
            },
        },
        disable_frontmatter = true,
        -- Optional, alternatively you can customize the frontmatter data.
        ---@return table
        note_frontmatter_func = function(note)
            -- Add the title of the note as an alias.
            if note.title then
                note:add_alias(note.title)
            end

            local out = {
                id = note.id,
                aliases = note.aliases,
                tags = note.tags,
            }

            -- add date only on init
            local getDate = function(metadata)
                local date = os.date '%Y-%m-%d'
                if metadata == nil then
                    return date
                end
                return metadata.date
            end

            local getHubs = function(metadata)
                local hubs = '[[]]'
                if metadata == nil then
                    return hubs
                end
                return metadata.hubs
            end

            local getRefs = function(metadata)
                local refs = '[[]]'
                if metadata == nil then
                    return refs
                end
                return metadata.refs
            end

            note.metadata = {
                date = getDate(note.metadata),
                -- last_edited = os.date "%Y %B %d",
                last_edited = os.date '%Y-%m-%d',
                hubs = getHubs(note.metadata),
                refs = getRefs(note.metadata),
            }
            -- `note.metadata` contains any manually added fields in the frontmatter.
            -- So here we just make sure those fields are kept in the frontmatter.
            if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
                for k, v in pairs(note.metadata) do
                    out[k] = v
                end
            end

            return out
        end,

        -- see below for full list of options 👇
    },
}
