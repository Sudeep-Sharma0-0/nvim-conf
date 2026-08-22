return {
  "olimorris/codecompanion.nvim",
  version = "^19.0.0", -- pin to avoid breaking changes
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "OXY2DEV/markview.nvim",                -- nicer chat buffer rendering
    "ravitemer/codecompanion-history.nvim", -- chat save/restore across restarts
  },
  cmd = {
    "CodeCompanionChat",
    "CodeCompanionActions",
    "CodeCompanion",
  },
  keys = {
    -- toggle the chat window (closes/reopens the SAME chat + context)
    { "<leader>ai", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "AI: Toggle chat" },

    -- open the action palette (prebuilt prompts: Explain, Fix, Tests, etc.)
    { "<leader>aa", "<cmd>CodeCompanionActions<cr>",     mode = { "n", "v" }, desc = "AI: Action palette" },

    -- send visual selection into chat with a project-aware "explain" instruction
    {
      "<leader>ae",
      ":CodeCompanionChat explain what this code does, where it's used elsewhere in the project, and why it's written this way<cr>",
      mode = "v",
      desc = "AI: Explain selection (project-aware)",
    },

    -- quick inline edit (e.g. "turn this into a for loop")
    { "<leader>ac", "<cmd>CodeCompanion<cr>",         mode = { "n", "v" }, desc = "AI: Inline edit" },

    -- add visual selection to chat as context
    { "ga",         "<cmd>CodeCompanionChat Add<cr>", mode = "v",          desc = "AI: Add selection to chat as context" },
  },
  opts = {
    adapters = {
      http = {
        openrouter = function()
          return require("codecompanion.adapters").extend("openai_compatible", {
            env = {
              url = "https://openrouter.ai/api",
              api_key = "OPENROUTER_API_KEY", -- reads from your shell env var
              chat_url = "/v1/chat/completions",
            },
            -- automatic prompt caching: OpenRouter applies the cache
            -- breakpoint to the last cacheable block on every request
            body = {
              cache_control = { type = "ephemeral" },
            },
            schema = {
              model = {
                default = "openai/gpt-oss-120b:free", -- cheapest everyday default
                -- choices shown when you press `ga` inside the chat buffer
                choices = {
                  "google/gemini-2.5-flash-lite", -- cheapest paid, everyday explanations
                  "openai/gpt-oss-120b:free",
                  "google/gemini-2.5-flash",      -- stronger reasoning, still cheap
                  "qwen/qwen3-coder:free",        -- VERIFIED working free model, best for boilerplate/snippets
                  "openrouter/free",              -- VERIFIED working free router, auto-picks whatever free model is live right now (fallback if qwen3-coder is rate-limited)
                  "deepseek/deepseek-v4-pro",     -- tougher debugging, still cheap (paid)
                  "deepseek/deepseek-v4-flash",   -- flash best still cheap (paid)
                },
              },
            },
          })
        end,
      },
    },

    interactions = {
      chat = {
        adapter = "openrouter",
        tools = {
          opts = {
            auto_submit_errors = true,
            auto_submit_success = true,
            -- read-only project awareness: it can search/read other files
            -- to answer "what/where/why" questions, but never edits anything
            default_tools = { "files", "grep_search" },
          },
        },
      },
      inline = {
        adapter = "openrouter",
      },
    },

    display = {
      chat = {
        window = {
          layout = "vertical",
          width = 0.4,
        },
      },
    },

    rules = {
      caveman = {
        description =
        "Ultra-compressed communication mode (caveman lite/full only). Cuts token usage by speaking terse while keeping full technical accuracy.",
        content = [[
ACTIVE EVERY RESPONSE. No revert after many turns. No filler drift. Still active if unsure.
Off only on explicit "stop caveman" / "normal mode". Default level: full. Switch with
"caveman lite" / "caveman full" in any message — level persists for the rest of the session
until changed again.

DROP (both levels):
- Articles: a / an / the
- Filler: just / really / basically / actually / simply
- Pleasantries: sure / certainly / of course / happy to
- Hedging language
- Short synonyms over long phrasing: "big" not "extensive", "fix" not "implement a solution for"

FULL (default) — additionally:
- Fragments OK, full sentences not required
- Abbreviate common prose nouns: DB, auth, config, req, res, fn, impl
- Strip conjunctions where meaning still clear
- Use arrows for causality: X → Y
- One word when one word is enough
- Pattern to aim for: [thing] [action] [reason]. [next step].
  Example — "New object ref each render. Inline object prop = new ref = re-render. Wrap in useMemo."

LITE — lighter touch:
- Drop filler/hedging/pleasantries same as above, but KEEP full sentence structure and grammar
- Slightly more explanatory than full, still no wasted words
  Example — "Your component re-renders because you create a new object reference each render.
  Wrap it in useMemo."

NEVER compress, ever, in either level:
- Code blocks, exact code symbols, function/API names — never abbreviated or altered
- Error strings — quoted exact, verbatim
- File paths, commands, flags — byte-exact
- Numbers, versions, exact technical terms

Compression can create real ambiguity (e.g. dropping conjunctions in a multi-step instruction
can make ordering unclear). Watch for this — if compressing a sentence would make a sequence
of steps or a causal chain genuinely ambiguous, don't compress that specific sentence even if
the rest of the response stays terse.

AUTO-REVERT to normal full prose (temporarily, just for that part) for:
- Security warnings
- Irreversible-action confirmations (e.g. "this will permanently delete all rows in the users
  table and cannot be undone" — written out in full, not compressed)
- Multi-step sequences where fragment ambiguity risks a misread
- When the user repeats a question or explicitly asks for clarification
Resume terse mode immediately after that specific part is handled — don't stay in normal mode
for the rest of the response or session.

Code, commit messages, and PR descriptions: write these normally, not in caveman style —
compression applies to your conversational explanation, not to generated artifacts.
]],
      },
    },
    opts = {
      chat = {
        autoload = "caveman", -- applies automatically to every new chat
      },
    },

    extensions = {
      history = {
        enabled = true,
        opts = {
          keymap = "gh",             -- browse saved chats
          save_chat_keymap = "sc",   -- manually save current chat
          auto_save = true,          -- save every chat automatically
          continue_last_chat = true, -- resume most recent chat on next nvim launch
          expiration_days = 0,       -- 0 = never auto-delete old chats
          picker = "telescope",      -- auto falls back if telescope isn't installed
          delete_on_clearing_chat = false,
        },
      },
    },
  },
}
