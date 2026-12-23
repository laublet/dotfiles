-- Migrated from zellij, WezTerm, and Ghostty.

-- WezTerm smart-splits, reproduced with custom actions. In Neovim the
-- original Ctrl/Alt+arrow chords are written back to Neovim; elsewhere they
-- drive Rex.
local function foreground_is_nvim()
  local proc = rex.block.call("com.superlogical.terminal", "process", {})
  local fg = proc and proc.foreground
  if not fg then
    return false
  end
  local name = fg.name or fg.argv0 or fg.path or ""
  return name == "nvim" or name == "vim" or name:match("[/\\]n?vim$") ~= nil
end

rex.action{
  name = "smart_focus",
  title = "Focus Pane or Send Arrow to Neovim",
  args = { direction = "string", sequence = "string" },
  run = function(_, args)
    if foreground_is_nvim() then
      rex.block.call("com.superlogical.terminal", "write", { data = args.sequence })
    else
      rex.session.focus_direction{ direction = args.direction }
    end
  end,
}

rex.action{
  name = "smart_resize",
  title = "Resize Pane or Send Arrow to Neovim",
  args = { direction = "string", sequence = "string" },
  run = function(_, args)
    if foreground_is_nvim() then
      rex.block.call("com.superlogical.terminal", "write", { data = args.sequence })
    else
      rex.client.queue("pane.resize", { direction = args.direction, amount = 3 })
    end
  end,
}

rex.action{
  name = "smart_move",
  title = "Move Pane or Send Arrow to Neovim",
  args = { direction = "string", sequence = "string" },
  run = function(_, args)
    if foreground_is_nvim() then
      rex.block.call("com.superlogical.terminal", "write", { data = args.sequence })
    else
      rex.client.queue("pane.move", { direction = args.direction })
    end
  end,
}

-- Focus panes with Ctrl+arrow, plus Ctrl+Shift+arrow as the macOS fallback.
rex.bind("ctrl+left", "smart_focus", { direction = "left", sequence = "\27[1;5D" })
rex.bind("ctrl+right", "smart_focus", { direction = "right", sequence = "\27[1;5C" })
rex.bind("ctrl+up", "smart_focus", { direction = "up", sequence = "\27[1;5A" })
rex.bind("ctrl+down", "smart_focus", { direction = "down", sequence = "\27[1;5B" })
rex.bind("ctrl+shift+left", "smart_focus", { direction = "left", sequence = "\27[1;6D" })
rex.bind("ctrl+shift+right", "smart_focus", { direction = "right", sequence = "\27[1;6C" })
rex.bind("ctrl+shift+up", "smart_focus", { direction = "up", sequence = "\27[1;6A" })
rex.bind("ctrl+shift+down", "smart_focus", { direction = "down", sequence = "\27[1;6B" })

-- Resize panes with Ctrl+Alt+arrow.
rex.bind("ctrl+alt+left", "smart_resize", { direction = "left", sequence = "\27[1;7D" })
rex.bind("ctrl+alt+right", "smart_resize", { direction = "right", sequence = "\27[1;7C" })
rex.bind("ctrl+alt+up", "smart_resize", { direction = "up", sequence = "\27[1;7A" })
rex.bind("ctrl+alt+down", "smart_resize", { direction = "down", sequence = "\27[1;7B" })

-- Swap/move panes with Ctrl+Alt+Shift+arrow.
rex.bind("ctrl+alt+shift+left", "smart_move", { direction = "left", sequence = "\27[1;8D" })
rex.bind("ctrl+alt+shift+right", "smart_move", { direction = "right", sequence = "\27[1;8C" })
rex.bind("ctrl+alt+shift+up", "smart_move", { direction = "up", sequence = "\27[1;8A" })
rex.bind("ctrl+alt+shift+down", "smart_move", { direction = "down", sequence = "\27[1;8B" })

-- WezTerm tab switching: shift+cmd+arrow, with ctrl+tab passthrough for Neovim.
rex.bind("shift+cmd+left", "client.tab.previous")
rex.bind("shift+cmd+right", "client.tab.next")
rex.bind("shift+cmd+,", "client.tab.rename")
rex.bind("ctrl+tab", "pane.send_key", { key = "ctrl+pagedown" })
rex.bind("ctrl+shift+tab", "pane.send_key", { key = "ctrl+pageup" })

-- WezTerm tab moving.
rex.bind("ctrl+shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+shift+cmd+right", "client.tab.move", { direction = "forward" })

-- Rex default preserved: cmd+9 (last tab).

-- WezTerm pane zoom.
rex.bind("shift+cmd+z", "pane.zoom")

-- WezTerm key passthroughs.
rex.bind("ctrl+t", "pane.send_key", { key = "ctrl+t" })
rex.bind("ctrl+shift+t", "pane.send_key", { key = "ctrl+shift+t" })
rex.bind("ctrl+w", "pane.send_key", { key = "ctrl+w" })
rex.bind("ctrl+shift+w", "pane.send_key", { key = "ctrl+shift+w" })
