# `fileref.nvim`

A _very_ minimal plugin to yank LLM style file references (`@lua/fileref.lua#L10-20`) to the clipboard.
You can then paste these references into tools like Claude Code, OpenCode, etc., and they will resolve to the exact file and line range in your codebase.

## Example

In normal mode, `yank()` anywhere on line 10 of `lua/fileref.lua` yanks:

```
@lua/fileref.lua#L10
```

In visual mode, selecting any part of lines 10–20 yanks:

```
@lua/fileref.lua#L10-L20
```

Paths are relative to Neovim's current working directory (`:pwd`).

## Installation

### Using `vim.pack` (`:h vim.pack`)

```lua
vim.pack.add({ "bajankristof/fileref.nvim" })
-- You can set up a keymap like this to call `yank()` with default options:
vim.keymap.set({ "n", "v" }, "<leader>fy", function()
  require("fileref").yank()
end, { desc = "Copy file reference" })
-- You can also set up per-call options like this:
vim.keymap.set({ "n", "v" }, "<leader>fy", function()
  require("fileref").yank({
    prefix = "@",
    separator = "#",
    register = "+",
  })
end, { desc = "Copy file reference with custom options" })
-- You can also just get a file reference string without yanking it like this:
vim.keymap.set({ "n", "v" }, "<leader>fp", function()
  local ref = require("fileref").get()
  print(ref) -- or do something else with the reference string
end, { desc = "Get file reference" })
```

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "bajankristof/fileref.nvim",
  config = function()
    -- You can set up a keymap like this to call `yank()` with default options:
    vim.keymap.set({ "n", "v" }, "<leader>fy", function()
      require("fileref").yank()
    end, { desc = "Copy file reference" })
    -- You can also set up per-call options like this:
    vim.keymap.set({ "n", "v" }, "<leader>fy", function()
      require("fileref").yank({
        prefix = "@",
        separator = "#",
        register = "+",
      })
    end, { desc = "Copy file reference with custom options" })
    -- You can also just get a file reference string without yanking it like this:
    vim.keymap.set({ "n", "v" }, "<leader>fp", function()
      local ref = require("fileref").get()
      print(ref) -- or do something else with the reference string
    end, { desc = "Get file reference" })
  end,
}
```

## Configuration

```lua
{
  prefix = "@", -- The prefix to use for file references (default: "@")
  separator = "#", -- The separator between the file path and line numbers (default: "#")
  register = "+", -- The register to use for yanking (default: "+")
}
```

The default `register = "+"` writes to the system clipboard, which requires a Neovim build with clipboard support and a clipboard provider on your system. Run `:checkhealth provider.clipboard` or see `:h clipboard` if yanking doesn't seem to land in your OS clipboard. To use Neovim's unnamed register instead, set `register = '"'`.
