-- Loaded only when Neovim is embedded in VS Code (see keymaps.lua).
--
-- Division of labour: Neovim owns normal/visual mode (motions, operators, text
-- objects, macros, registers). VS Code owns the UI, LSP, completion and insert
-- mode. So every LazyVim keymap whose implementation was a *plugin UI*
-- (telescope, neo-tree, lazygit, trouble) has to be re-pointed at the
-- equivalent VS Code command; keymaps that are pure text editing already work.
--
-- LazyVim's own `extras.vscode` already binds: <leader><space>, <leader>/,
-- <leader>ss, <leader>ft, <c-/>, <S-h>, <S-l>. Those are not repeated here.

local vscode = require("vscode")

---@param cmd string VS Code command id (⇧⌘P → gear icon reveals it)
---@param opts? table forwarded to vscode.action (args, range, ...)
local function action(cmd, opts)
  return function()
    vscode.action(cmd, opts)
  end
end

local map = vim.keymap.set

-- ── Files / search ─────────────────────────────────────────────────────────
map("n", "<leader>ff", action("workbench.action.quickOpen"), { desc = "Find file" })
map("n", "<leader>fF", action("workbench.action.quickOpen"), { desc = "Find file (cwd)" })
map("n", "<leader>fr", action("workbench.action.openRecent"), { desc = "Recent" })
map("n", "<leader>fn", action("workbench.action.files.newUntitledFile"), { desc = "New file" })
map("n", "<leader>e", action("workbench.view.explorer"), { desc = "Explorer" })
map("n", "<leader>fe", action("workbench.view.explorer"), { desc = "Explorer" })
map("n", "<leader>sg", action("workbench.action.findInFiles"), { desc = "Grep" })
map("n", "<leader>sw", function()
  vscode.action("workbench.action.findInFiles", { args = { query = vim.fn.expand("<cword>") } })
end, { desc = "Grep word under cursor" })
map("x", "<leader>sw", function()
  -- yank the selection to the unnamed register, then seed the search box with it
  vim.cmd('noautocmd normal! "vy')
  vscode.action("workbench.action.findInFiles", { args = { query = vim.fn.getreg("v") } })
end, { desc = "Grep selection" })
map("n", "<leader>sk", action("workbench.action.openGlobalKeybindings"), { desc = "Keymaps" })
map("n", "<leader>sc", action("workbench.action.showCommands"), { desc = "Commands" })

-- ── LSP ────────────────────────────────────────────────────────────────────
map("n", "gd", action("editor.action.revealDefinition"), { desc = "Goto definition" })
map("n", "gD", action("editor.action.revealDeclaration"), { desc = "Goto declaration" })
map("n", "gr", action("editor.action.goToReferences"), { desc = "References" })
map("n", "gI", action("editor.action.goToImplementation"), { desc = "Goto implementation" })
map("n", "gy", action("editor.action.goToTypeDefinition"), { desc = "Goto type definition" })
map("n", "K", action("editor.action.showHover"), { desc = "Hover" })
map("n", "gK", action("editor.action.triggerParameterHints"), { desc = "Signature help" })
map({ "n", "x" }, "<leader>ca", action("editor.action.quickFix"), { desc = "Code action" })
map("n", "<leader>cr", action("editor.action.rename"), { desc = "Rename" })
map("n", "<leader>cf", action("editor.action.formatDocument"), { desc = "Format" })
map("x", "<leader>cf", action("editor.action.formatSelection"), { desc = "Format selection" })
map("n", "<leader>cs", action("workbench.action.gotoSymbol"), { desc = "Document symbols" })
map("n", "<leader>cS", action("workbench.action.showAllSymbols"), { desc = "Workspace symbols" })

-- ── Diagnostics ────────────────────────────────────────────────────────────
map("n", "]d", action("editor.action.marker.next"), { desc = "Next diagnostic" })
map("n", "[d", action("editor.action.marker.prev"), { desc = "Prev diagnostic" })
map("n", "<leader>cd", action("editor.action.marker.next"), { desc = "Line diagnostics" })
map("n", "<leader>xx", action("workbench.actions.view.problems"), { desc = "Problems" })
map("n", "<leader>xX", action("workbench.actions.view.problems"), { desc = "Problems" })

-- ── Buffers (VS Code editors) ──────────────────────────────────────────────
map("n", "<leader>bd", action("workbench.action.closeActiveEditor"), { desc = "Close editor" })
map("n", "<leader>bo", action("workbench.action.closeOtherEditors"), { desc = "Close other editors" })
map("n", "<leader>bb", action("workbench.action.quickOpenPreviousRecentlyUsedEditor"), { desc = "Alt editor" })
map("n", "<leader>`", action("workbench.action.quickOpenPreviousRecentlyUsedEditor"), { desc = "Alt editor" })

-- ── Windows / splits ───────────────────────────────────────────────────────
-- VS Code editor groups, not nvim windows: nvim only ever sees one window here.
map("n", "<leader>|", action("workbench.action.splitEditorRight"), { desc = "Split right" })
map("n", "<leader>-", action("workbench.action.splitEditorDown"), { desc = "Split down" })
map("n", "<leader>wd", action("workbench.action.closeActiveEditor"), { desc = "Close split" })
-- <C-hjkl> view navigation is NOT mapped here on purpose. The extension only
-- forwards ctrl-keys to Neovim under `editorTextFocus`, so a mapping on this
-- side works leaving the editor and is dead everywhere else -- you could walk
-- into the sidebar and never walk back. It lives in keybindings.json instead,
-- where it binds in every focus context.

-- ── Git ────────────────────────────────────────────────────────────────────
-- lazygit is a terminal UI and cannot render inside the embedded nvim.
map("n", "<leader>gg", action("workbench.view.scm"), { desc = "Source control" })
map("n", "<leader>gs", action("workbench.view.scm"), { desc = "Source control" })
map("n", "]h", action("workbench.action.editor.nextChange"), { desc = "Next hunk" })
map("n", "[h", action("workbench.action.editor.previousChange"), { desc = "Prev hunk" })

-- ── Folds ──────────────────────────────────────────────────────────────────
-- VS Code owns folding; nvim's fold state is not synced to it.
map("n", "za", action("editor.toggleFold"), { desc = "Toggle fold" })
map("n", "zR", action("editor.unfoldAll"), { desc = "Open all folds" })
map("n", "zM", action("editor.foldAll"), { desc = "Close all folds" })
map("n", "zc", action("editor.fold"), { desc = "Close fold" })
map("n", "zo", action("editor.unfold"), { desc = "Open fold" })

-- ── Misc ───────────────────────────────────────────────────────────────────
map("n", "<leader>qq", action("workbench.action.quit"), { desc = "Quit" })
map("n", "<leader>ub", action("workbench.action.toggleSidebarVisibility"), { desc = "Toggle sidebar" })
map("n", "<leader>uz", action("workbench.action.toggleZenMode"), { desc = "Zen mode" })

-- No j/k -> gj/gk mapping: the extension force-sets `wrap = false` on every
-- buffer (runtime/lua/vscode/force-options.lua), so Neovim sees one screen line
-- per logical line and gj/gk are identical to j/k. VS Code does the soft-wrap
-- rendering on its own side, which Neovim never learns about.
