# Drylab for AI apps

Use your [Drylab](https://thedrylab.com) account from Claude, ChatGPT, Codex, Cursor, VS Code and Antigravity. Start Drylab analyses from your AI app's chat, follow them as they run, approve their plans, work with files in your Drylab Storage, and run accelerated tools.

Server URL: `https://mcp.thedrylab.com/mcp` (remote, Streamable HTTP, OAuth sign-in). Nothing to install.

This repository holds only the plugin packages that point at that URL. It contains no server code and no secrets.

## Connect

The first time a Drylab tool runs, your browser opens the Drylab sign-in. Drylab then shows what the app is asking for: you turn each module on or off and select Allow.

| App | How |
|---|---|
| Claude (web, desktop) | One-click official Claude Directory install: https://claude.ai/plugins/id/plugin_01ANhvfdxkF8EEkm2RyRhicN (or Settings > Connectors > Add custom connector, URL `https://mcp.thedrylab.com/mcp`) |
| Claude Code | `claude mcp add --transport http drylab https://mcp.thedrylab.com/mcp` |
| ChatGPT | Settings > Apps > Drylab (or Developer mode > add `https://mcp.thedrylab.com/mcp`) |
| Codex CLI | `codex mcp add drylab --url https://mcp.thedrylab.com/mcp`, then `codex mcp login drylab` |
| Cursor | Install from the Cursor Marketplace, or add `{"mcpServers": {"drylab": {"url": "https://mcp.thedrylab.com/mcp"}}}` to `~/.cursor/mcp.json` |
| VS Code (Copilot agent mode) | One-click official MCP Registry install: `vscode:mcp/by-name/com.thedrylab/drylab` (or Command palette > MCP: Add Server > HTTP, URL `https://mcp.thedrylab.com/mcp`) |
| Antigravity | Install from the MCP Store, or `agy plugin install https://github.com/Drylab-AI/drylab-mcp-plugin` |

Settings > Drylab MCP in the Drylab app shows the exact step for each app and confirms when it is connected. Step-by-step guide with screenshots: https://docs.thedrylab.com/drylab-mcp/connect-an-app

## What the app can use

You choose these on the Drylab sign-in page. Only Account and projects is required.

| Module | What it allows | Credits |
|---|---|---|
| Account and projects | See your name, plan, credits, projects, chats and job status, and find files by name | No |
| Vault | Open, read, upload and download files in your Drylab Storage (without it, the app can find files by name only) | No |
| Chats | Start Drylab chats, reply, steer or stop them, and answer their plan and question cards | Yes, same as in the Drylab app |
| Accelerated tools | Run tools such as samtools or Boltz-2 and cancel their jobs | Yes, per run |

To change or remove an app's access, open Drylab > Settings > Drylab MCP, select the app, and choose Change or Disconnect. A change applies on the app's next call.

## Tools

| Group | Tools |
|---|---|
| Account | `whoami`, `project_list`, `project_create`, `usage_get`, `machine_list` |
| Chats | `chat_list`, `chat_search`, `chat_get`, `chat_start`, `chat_send`, `chat_watch`, `chat_steer`, `chat_stop`, `chat_files` |
| Cards | `plan_respond`, `question_answer`, `decision_submit`, `step_review` |
| Storage | `vault_list`, `vault_search`, `vault_read`, `vault_upload_init`, `vault_upload_complete`, `vault_download_url` |
| Resources | `resource_search`, `resource_get` |
| Accelerated tools | `tool_search`, `tool_schema`, `tool_run`, `job_list`, `job_get`, `job_cancel` |

Every tool has a title and is marked read-only, write, or destructive (tools that spend credits are marked destructive, so your app asks before running them).

## Included skills and rules

Installing the plugin bundles three workflow skills and an always-on best-practice rule alongside the MCP server:

- **Skills** (`skills/`):
  - `drylab-analysis` — starting Drylab analyses, following runs with `chat_watch`, and handling plan, question, decision, and step-review cards.
  - `drylab-storage` — browsing and searching Drylab Storage, reading small text files vs downloading binaries, and 3-step file uploads.
  - `drylab-accelerated-tools` — searching tools, inspecting schemas before running, confirming credit spend, and tracking or cancelling jobs.
- **Rules** (`rules/drylab-mcp.mdc` for Cursor, `rules/AGENTS.md` for Antigravity, `com.github.copilot/rules/drylab-mcp.md` for VS Code / Copilot): credit confirmation before spend, handling `untrusted_content` as data only, and never sending PHI through connected AI apps.

## Example prompts

- "Use Drylab to analyse my counts.csv and find differentially expressed genes."
- "List my Drylab projects and the analyses I ran this week."
- "Upload results.csv to my Tumor RNA-seq project in Drylab."
- "Run samtools faidx on my FASTA file in Drylab Storage and show the index."

## Privacy and security

- Your Drylab password is never shared with the app: you sign in on the Drylab website. The app gets a sign-in token that works only with the Drylab MCP server and only for the modules you allowed. Each token lasts one hour and renews automatically while the app stays connected; an app unused for 30 days must sign in again. Disconnecting stops its access on its next request.
- The MCP server keeps no copy of your files or chats. It logs each request (time, tool, result and reference ids, never what you or the app typed) for 30 days to run and secure the service.
- Text from your files and chats is marked as data, not instructions, when it is returned to the AI app.
- Drylab does not use data accessed through AI apps to train AI models, and does not sell it.
- Never send patient-identifying health information through a connected AI app.

Privacy policy: https://thedrylab.com/privacy-policy
Terms of service: https://thedrylab.com/terms

## For reviewers

Drylab needs an account. Marketplace reviewers can ask for a free reviewer account with credits at support@thedrylab.com, or use the one given in the submission form.

## Support

support@thedrylab.com · https://docs.thedrylab.com/drylab-mcp

## License

MIT, see [LICENSE](LICENSE). This license covers the files in this repository only, not the Drylab service.
