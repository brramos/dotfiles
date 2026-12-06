-- Rex config: key bindings, key modes and custom actions.
-- Docs: https://www.superlogical.com/rex/docs
--
-- After editing:  rex config check   (report errors)
--                 rex config reload  (apply without restarting)
--
-- Font, theme and font size are set in the Rex app's settings, not here.
--
-- Key format: modifiers + key joined by "+", e.g. "cmd+d", "shift+cmd+d",
-- "ctrl+alt+left". Modifiers: cmd, ctrl, alt (opt), shift.
-- List actions and their arguments: rex actions   (or: rex -C <client> actions)
-- See what each key does now:       rex keymap

-- Examples (remove the leading "--" to turn one on) --------------------------

-- Zoom the focused pane to fill the tab
-- rex.bind("cmd+e", "pane.zoom")

-- Split the pane below, e.g. for a test or log pane under Neovim
-- rex.bind("shift+cmd+d", "pane.split", { direction = "down" })

-- Move between panes with ctrl+alt+arrows (default is alt+cmd+arrows)
-- rex.bind("ctrl+alt+left", "pane.focus", { direction = "left" })
-- rex.bind("ctrl+alt+right", "pane.focus", { direction = "right" })
-- rex.bind("ctrl+alt+up", "pane.focus", { direction = "up" })
-- rex.bind("ctrl+alt+down", "pane.focus", { direction = "down" })

-- Resize mode: press cmd+r, then arrows to resize, = to even out, enter to leave
-- rex.bind("cmd+r", "client.mode.enter", { name = "resize" })
-- rex.bind("resize/left", "pane.resize", { direction = "left" })
-- rex.bind("resize/right", "pane.resize", { direction = "right" })
-- rex.bind("resize/up", "pane.resize", { direction = "up" })
-- rex.bind("resize/down", "pane.resize", { direction = "down" })
-- rex.bind("resize/=", "pane.balance")
-- rex.bind("resize/enter", "client.mode.exit")

-- Remove a default shortcut so the key goes to the terminal instead
-- rex.unbind("cmd+k")
