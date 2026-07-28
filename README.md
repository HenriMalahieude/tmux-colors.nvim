# XTERM Style TMUX Colorscheme

A colorscheme inspired by TMUX's default theme. Dynamically detects if there is an active TMUX session, and changes the colorscheme accordingly (primarily used for external plugins).

<table width=100%>
    <tr>
        <td width=50%>
            <img content="./imgs/example1.png" />
        </td>
        <td width=50%>
            <img content="./imgs/example2.png" />
        </td>
    </tr>
    <tr>
        <td width=50%>
            <img content="./imgs/example3.png" />
        </td>
        <td width=50%>
            <img content="./imgs/example4.png" />
        </td>
    </tr>
</table>

Has only been tested on Neovim v0.12, use other versions at your own risk.

Themes Currently Designed:
* tmux-system

If you'd like to add some more colorschemes, I am accepting pull requests

<details>
    <summary> How to Configure </summary>

lazy.vim:
```lua
{
    "HenriMalahieude/xterm-tmux.nvim",
    lazy = true,
    priority = 1000,
    opts = { --if not specified or empty, these are the defaults
        style = "tmux-system",

        tmux_detection = {
            enabled = true,
            prefer_active = false, --if enabled = false, use active in external plugins
            active_style = "tmux-system", --if detected sets theme to this, otherwise, to .style
        },

        transparent = false,
        terminal_colors = false,
        styles = {
            ---NOTE: Will overwrite any setting used in this plugin (such as fg)
            ---@type vim.api.keyset.highlight
            comments = { italic = false },
            keywords = { italic = false },
            functions = { italic = false },
            variables = { italic = false },

            sidebars = "dark",
            floats = "dark",
        },

        dim_inactive = false,

        ---@param colors ColorScheme
        on_colors = function(colors) end,

        ---@param colors ColorScheme
        on_highlights = function(highlights, colors) end, --TODO

        plugins = { --sets which plugins these colors will be enabled for
            all = true,
        }

    },
    config = function(_, opts)
        --require("xterm-tmux").setup(opts) --NOTE: only needed if you have a non-default opts

        vim.cmd [[colorscheme tmux-system]]
    end,
}

```
Idk for other package managers...

</details>

<details>
    <summary> Supported Plugins </summary>

* Lualine
* Bufferline
* gitsigns
* indent-blankline
* Neotree
* Noice

If you'd like to add other plugins, feel free to make a pull request
</details>

<details>
    <summary> Configuring Specific Plugins </summary>

lualine:
```lua
require("lualine").setup{
    options = {
        theme = "tmux-system"
    }
}
```

</details>
