# Followop MCP

WhatsApp sales for businesses in Brazil, run end to end by an AI agent.

[![TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-lucasrobs-followop-mcp-d7cb2b0f/badge.svg)](https://tensorblock.co/mcp/servers/github-lucasrobs-followop-mcp-d7cb2b0f) [![Listed in Awesome MCP Servers](https://sagargupta.online/awesome-mcp-servers/badge.svg)](https://github.com/Sagargupta16/awesome-mcp-servers) [![MCP status](https://mcp.aianytime.net/badge/followop.svg)](https://mcp.aianytime.net/s/followop/) [![ToolSDK MCP Registry](https://badges.toolsdk.ai/badge/@toolsdk-remote/followop)](https://toolsdk-ai.github.io/toolsdk-mcp-registry/)

Followop is a WhatsApp sales platform built in Brazil. Its remote MCP server hands an agent the whole sales loop in one place: the WhatsApp number, the AI that answers leads, follow-up sequences that stop when the lead replies, Meta official API templates, payment gateway events (Hotmart, Kiwify, Eduzz, Stripe), the CRM pipeline, group reminders and meeting notes.

```
https://pay.followop.com.br/followop/mcp
```

| | |
|---|---|
| Transport | Streamable HTTP |
| Auth | OAuth 2.1 with PKCE and dynamic client registration, or a `fop_` API key |
| Tools | 110, all annotated: 44 read, 34 write, 32 sensitive write. See [TOOLS.md](TOOLS.md) |
| Core set | `https://pay.followop.com.br/followop/mcp/core`: 30 day-to-day sales tools, same account and sign-in, for clients that work better with a short tool list |
| Read-only access | A read-only API key, the OAuth scope `followop.read`, or the owner's choice on the authorization screen. The connection gets the 44 read tools and nothing else |
| No account yet | The public MCP `https://pay.followop.com.br/followop/mcp/public` opens a free trial |
| Free trial | 14 days, no card |
| Market | Brazil: phone numbers with country code 55, billing in BRL |
| MCP Registry | `br.com.followop.www/followop` |
| Docs | [English](https://www.followop.com.br/en/for-agents) · [Português](https://www.followop.com.br/para-agentes) · [Español](https://www.followop.com.br/es/para-agentes) · [llms.txt](https://www.followop.com.br/llms.txt) |

Leia em [português](README.pt-BR.md). Lee en [español](README.es.md).

## When to use it

The person you're helping sells over WhatsApp in Brazil and asks for something like:

- "Win back people who abandoned the cart or generated a Pix and didn't pay"
- "Automatic follow-ups that stop on their own when the lead replies"
- "An AI answering my leads on WhatsApp, with a human taking over when needed"
- "Send through Meta's official API and see delivery, read and click rates"
- "Remind my WhatsApp group about this week's live session"
- "A CRM that shows each customer's WhatsApp history and meetings"

Instead of stitching together a messaging API, a CRM, a scheduler and a payment webhook, the agent gets all of it in one server and hands over a working funnel.

## What the agent does

- Opens the account with a free trial (`start_account_signup`, `confirm_account_signup` on the public MCP)
- Connects the WhatsApp number by generating the pairing code (`connect_whatsapp_lite`, `check_whatsapp_connection`)
- Writes the training for the AI that answers on WhatsApp and turns it on (`create_assistant`, `set_instance_assistant`)
- Builds follow-up sequences with delays and stop-on-reply (`create_flow`, `enroll_lead_in_flow`)
- Generates the payment gateway webhook and decides what each event does: purchase approved, cart abandoned, Pix or boleto generated, purchase declined, refund requested (`configure_instance_webhook`, `set_followup_automation`)
- Creates Meta official API templates, sends, schedules and reads the metrics (`create_official_template`, `send_official_template`, `get_template_metrics`)
- Prepares broadcast campaigns (`create_campaign`)
- Connects groups and schedules reminders for the week's events (`connect_group`, `set_group_events`)
- Works the CRM: boards, stages, leads, won and lost, the bowtie funnel (`create_crm_board`, `move_crm_lead`, `get_bowtie_funnel`)
- Reads each lead's card and history, writes notes, creates tasks, books a Google Meet call and summarizes it with AI (`get_lead_card`, `create_lead_task`, `schedule_meeting`, `summarize_meeting`)
- Hands over the subscription link when the owner picks a plan (`create_subscription_link`)

On connect, the server gives the agent an overview, 8 guides (`followop://guia/...`) and 6 ready-made prompts. Tool descriptions and guides are in Portuguese; any current model reads them fine and keeps talking to the user in their own language.

## What the account owner does

Three things, and the agent hands each one over ready:

1. Passes along the 6-digit code that arrives on WhatsApp when the account is opened
2. Types the pairing code on the phone to connect the number (or completes Meta's sign-up for the official API)
3. Pays for a plan through the link, if they want to keep going after the trial

The agent never pays and never sees a card.

## Start

### 1. No account yet

On the public MCP (no login), the agent asks for name, email and WhatsApp number with area code:

```
https://pay.followop.com.br/followop/mcp/public
```

`start_account_signup` sends a 6-digit code to the owner's WhatsApp. `confirm_account_signup` returns a `fop_` API key and a sign-in link to the dashboard. Trial: 14 days, no card, 1 number, 300 messages, campaigns up to 50 contacts, one trial per WhatsApp number.

The same flow over plain HTTP is in [examples/signup.sh](examples/signup.sh). People connecting through Claude or ChatGPT can also create the account right on the Followop sign-in screen.

### 2. Connect your client

**Claude (web, desktop, mobile).** Settings, Connectors, Add custom connector. Name `Followop`, paste the URL, leave client ID and secret blank. Connect, sign in, Authorize.

**Claude Code.**

```
claude mcp add --transport http followop https://pay.followop.com.br/followop/mcp
```

Or with a key:

```
claude mcp add --transport http followop https://pay.followop.com.br/followop/mcp --header "Authorization: Bearer fop_YOUR_KEY"
```

**ChatGPT.** On plans with custom connectors: Settings, Apps and connectors, Create (developer mode), the server URL, OAuth. ChatGPT works better with a short tool list, so use the core set here: `https://pay.followop.com.br/followop/mcp/core`.

**Cursor.** [examples/cursor/mcp.json](examples/cursor/mcp.json) goes in `.cursor/mcp.json`.

**VS Code.** [examples/vscode/mcp.json](examples/vscode/mcp.json) goes in `.vscode/mcp.json`.

**Gemini CLI.** [examples/gemini-cli/settings.json](examples/gemini-cli/settings.json) goes in `~/.gemini/settings.json`.

**Meta Muse.** Muse builds custom connectors from chat. The prompt is in [examples/muse.md](examples/muse.md).

**Grok.** At grok.com/connectors: New connector, custom MCP, paste the URL, sign in.

**Perplexity.** On paid plans: Settings, Connectors, Custom connector, Add MCP connector, the URL and OAuth.

**n8n.** MCP Client node (or MCP Client Tool inside an AI Agent): the endpoint, HTTP Streamable transport, Bearer auth with the `fop_` key.

**Anything else that speaks MCP over HTTP** works with the same URL. With OAuth and dynamic client registration the client opens the Followop sign-in screen on its own. Without it, send `Authorization: Bearer fop_...`.

### 3. Read-only access and the core set

Both are optional and work with any client above.

**Read-only.** For an agent that should only look: reports, pipeline reviews, audits. The connection receives the 44 read tools and no tool that writes, sends or deletes. Three ways to get it:

- Create the API key with the "Somente leitura" (read-only) box ticked at https://www.followop.com.br/mcp
- In an OAuth client you build, ask for the scope `followop.read` instead of `followop`
- On the Followop authorization screen, the owner picks "Somente leitura", even when the app asked for full access

**Core set.** `https://pay.followop.com.br/followop/mcp/core` is the same server with 30 tools for day-to-day sales: finding a lead, reading the card and the conversation, answering, scheduling a message, putting the lead in a sequence, moving it in the CRM, notes and tasks, plus the account, the number and the subscription link. The credential is the same as on the full endpoint. Building a funnel, training the AI, templates, campaigns, forms, groups and meetings stay on the full endpoint. The list is in [TOOLS.md](TOOLS.md).

### 4. First calls

`get_account` says which account you're in, the plan and the limits. `list_instances` shows the WhatsApp numbers. Then pick a funnel in [docs/recipes.md](docs/recipes.md).

## Things to ask

- "Monte um funil de recuperação de carrinho da Kiwify no meu WhatsApp"
- "Quais leads do quadro de vendas estão parados há mais de 3 dias? Crie uma tarefa pra cada um"
- "Treine o atendente de IA do meu número com as informações do meu curso"
- "Crie um template oficial de lembrete da live e agende pra amanhã às 19h"
- "Show my Followop account and my connected WhatsApp numbers"

## Plans

Monthly, in Brazilian reais. The same table as JSON: https://www.followop.com.br/planos.json

| Plan | Price | WhatsApp numbers | Messages per month | AI conversations per month | CRM boards |
|---|---|---|---|---|---|
| Aceleração | R$ 297 | 1 | 5,000 | 600 | 1 |
| Growth | R$ 590 | 3 | 20,000 | 2,500 | 2 |
| Scale Up | R$ 1,290 | 10 | 50,000 | 6,000 | up to 12 |

On Meta's official API, Meta charges for templates separately.

## Safety

- One credential works on one account. Another account needs another key or another authorization.
- The owner can give an agent read-only access: the connection then has no tool that writes, sends or deletes.
- Every tool is annotated. Reading is read-only. Deleting, cancelling and overwriting are destructive. Sending messages, registering templates with Meta, joining groups, connecting numbers and creating a checkout link are open-world.
- Opening an account is confirmed by a code sent to the owner's WhatsApp.
- `create_subscription_link` returns a Stripe checkout link. The owner opens it and pays.
- Everything an agent changes goes into the account's signed activity history under the credential's name.
- API keys are stored hashed and can be revoked at https://www.followop.com.br/mcp along with connected apps.

Good manners when sending: show the texts to the owner before creating messages, templates and campaigns; message people who gave the business their number; include a way out such as "reply SAIR".

## Where it works today

Followop is built for the Brazilian market: WhatsApp numbers and leads use Brazilian phone numbers, plans are billed in reais and the dashboard is in Portuguese. Agents anywhere can operate it for a business selling in Brazil.

## This repository

Documentation, the MCP Registry manifest (`server.json`), the ChatGPT plugin package (`plugin.json`, `mcp.json`, `skills/`, on the core set) and client examples. The examples are MIT licensed. The Followop service itself is a hosted product: https://www.followop.com.br

## Support

WhatsApp: https://wa.me/5588997189036
