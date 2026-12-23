-- https://github.com/yetone/avante.nvim
-- Chat/agent: provider = "mistral" (Mistral La Plateforme, mistral-medium-latest).
-- Backup chats: acp_providers.cursor / opencode → switch live with
--   :AvanteSwitchProvider cursor|opencode — runbook: vault Wiki/OpenCode — plan secours agent.md
-- Inline suggestions (Cursor Tab): provider = "codestral" (codestral-latest).
--   ACP providers cannot stream suggestions (see the Llm._stream patch in config).
-- Default prefix <leader>a (e.g. <leader>at toggle). LSP code actions: <leader>la.

return {
  "yetone/avante.nvim",
  cond = not vim.g.vscode,
  event = "VeryLazy",
  version = false,
  build = "make",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
    "stevearc/dressing.nvim",
    "nvim-treesitter/nvim-treesitter",
    -- Command parsing (required since the 2026-11 rewrite; was a rockspec before).
    { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
  },
  opts = {
    provider = "mistral",
    -- Cursor Tab (multi-location ghost): uses Llm.stream + providers.*, not ACP.
    -- Chat and suggestions are separate entries so each keeps its own model.
    auto_suggestions_provider = "codestral",
    mode = "agentic",
    behaviour = {
      auto_suggestions = true,
    },
    suggestion = {
      debounce = 600,
      throttle = 800,
    },
    mappings = {
      suggestion = {
        -- Tab is wired in cmp.lua (Avante ghost > cmp); keep Alt+l as fallback.
        accept = "<M-l>",
        dismiss = "<C-]>",
      },
    },
    acp_providers = {
      cursor = {
        command = os.getenv("HOME") .. "/.local/bin/cursor-agent",
        args = { "acp" },
        auth_method = "cursor_login",
        env = {
          HOME = os.getenv("HOME"),
          PATH = os.getenv("PATH"),
        },
      },
      opencode = {
        command = "opencode",
        args = { "acp" },
        env = {
          HOME = os.getenv("HOME"),
          PATH = os.getenv("PATH"),
        },
      },
    },
    -- Claude got no API key on this machine, so it is no longer wired as a
    -- fallback. To bring it back: add a `claude` entry (model + api key) and
    -- `:AvanteSwitchProvider claude`.
    -- Two entries on the same Mistral account: `mistral` for chat/agent,
    -- `codestral` for inline suggestions. The key lives in ~/.config/mistral/api_key
    -- (mode 600) and is read through `cmd:` — do NOT export MISTRAL_API_KEY in the
    -- shell: Vibe then switches to that API key tier and 403s on its vibe-free models.
    providers = {
      mistral = {
        __inherited_from = "openai",
        endpoint = "https://api.mistral.ai/v1",
        model = "mistral-medium-latest",
        timeout = 60000,
        api_key_name = "cmd:cat ~/.config/mistral/api_key",
        extra_request_body = {
          temperature = 0.2,
          max_tokens = 8192,
        },
      },
      -- Inline suggestions: code-specialized, streamed through plain
      -- chat/completions (OpenAI-compatible).
      codestral = {
        __inherited_from = "openai",
        endpoint = "https://api.mistral.ai/v1",
        model = "codestral-latest",
        timeout = 30000,
        api_key_name = "cmd:cat ~/.config/mistral/api_key",
        extra_request_body = {
          temperature = 0.2,
          max_tokens = 2048,
        },
      },
    },
  },
  config = function(_, opts)
    require("avante").setup(opts)

    -- Our entries inherit the `openai` base provider config, which carries
    -- extra_request_body.reasoning_effort / max_completion_tokens. Codestral
    -- rejects reasoning_effort outright ("reasoning_effort is not enabled for
    -- this model"), so strip the inherited keys from the merged functor.
    local Providers = require("avante.providers")
    local codestral = Providers.codestral
    if codestral and codestral.extra_request_body then
      codestral.extra_request_body.reasoning_effort = nil
      codestral.extra_request_body.max_completion_tokens = nil
    end

    -- Workaround: avante routes *every* request through the ACP agent while the
    -- main provider is an ACP one (`llm.lua` `M._stream` short-circuits on
    -- `Api.is_acp_provider()` before honouring `opts.provider`). Inline
    -- suggestions then receive chat text instead of the `<suggestions>` JSON and
    -- fail to decode. Hide the ACP status for the duration of a "suggesting"
    -- stream so the classic suggestion provider handles it; Config.provider is
    -- left untouched, so switching the chat back to ACP still works.
    local Api = require("avante.api")
    local Config = require("avante.config")
    local Llm = require("avante.llm")
    if not Llm._dotfiles_suggestion_patch then
      local orig_is_acp_provider = Api.is_acp_provider
      local in_suggestion = false
      Api.is_acp_provider = function()
        if in_suggestion then return false end
        return orig_is_acp_provider()
      end

      local orig_stream = Llm._stream
      Llm._stream = function(stream_opts)
        local sugg = Config.auto_suggestions_provider
        if
          stream_opts.mode == "suggesting"
          and sugg
          and not (Config.acp_providers or {})[sugg]
          and orig_is_acp_provider()
        then
          in_suggestion = true
          local ok, result = pcall(orig_stream, stream_opts)
          in_suggestion = false
          if not ok then
            error(result)
          end
          return result
        end
        return orig_stream(stream_opts)
      end
      Llm._dotfiles_suggestion_patch = true
    end

    -- Avante sidebar sets cursorline=false and winhighlight CursorLine:Normal (hides crosshair).
    vim.api.nvim_create_augroup("dotfiles_avante_crosshair", { clear = true })
    local fixing_crosshair = false
    local function restore_crosshair()
      if fixing_crosshair then
        return
      end
      local ft = vim.bo.filetype
      if not ft:match("^Avante") then
        return
      end

      local wh = vim.wo.winhighlight
      local needs_wh = wh:find("CursorLine:Normal", 1, true) or wh:find("CursorColumn:Normal", 1, true)
      local needs_cursor = not vim.wo.cursorline or not vim.wo.cursorcolumn
      if not needs_wh and not needs_cursor then
        return
      end

      fixing_crosshair = true
      if needs_cursor then
        vim.wo.cursorline = true
        vim.wo.cursorcolumn = true
      end
      if needs_wh then
        vim.wo.winhighlight = wh
          :gsub("CursorLine:Normal,", "CursorLine:CursorLine,")
          :gsub("CursorColumn:Normal,", "CursorColumn:CursorColumn,")
          :gsub("CursorLine:Normal", "CursorLine:CursorLine")
          :gsub("CursorColumn:Normal", "CursorColumn:CursorColumn")
      end
      fixing_crosshair = false
    end
    vim.api.nvim_create_autocmd({ "WinEnter", "FileType", "OptionSet" }, {
      group = "dotfiles_avante_crosshair",
      callback = function(ev)
        if ev.event == "OptionSet" and ev.match ~= "winhighlight" and ev.match ~= "cursorline" and ev.match ~= "cursorcolumn" then
          return
        end
        restore_crosshair()
      end,
    })
  end,
}
