---
name: followop-whatsapp-sales
description: Use when the user sells over WhatsApp in Brazil and wants to run day-to-day sales with Followop - find and work leads in the CRM, read and answer WhatsApp conversations, schedule messages, put a lead in a follow-up sequence, send approved Meta official templates, or check the account and the plan.
---

# Followop: WhatsApp sales in Brazil

Followop's tools, guides and prompts are written in Portuguese. Keep talking to the user in their own language.

This plugin connects to Followop's core set: 30 tools for day-to-day sales, at `https://pay.followop.com.br/followop/mcp/core`. Building a funnel, training the AI agent, creating Meta templates, broadcasts, forms, group reminders and meetings are not in this set. They are done in the Followop dashboard or on the full server, `https://pay.followop.com.br/followop/mcp`, with the same account. If the user asks for one of those, say so.

## Start

1. Call `get_account` to see the account, the plan, the limits, the plans on sale and whether this connection is read-only (`credential.access`). Then `list_instances` to see the WhatsApp numbers.
2. No number connected yet: call `connect_whatsapp_lite` with the owner's mobile number. The owner types the pairing code in WhatsApp (Linked devices, Link with phone number). Then call `check_whatsapp_connection`.

## Common jobs

- **Find and read a lead:** `search_crm_leads`, then `get_lead_card` and `get_lead_timeline`.
- **Work the pipeline:** `list_crm_boards` and `list_crm_stages`, then `create_crm_lead`, `update_crm_lead`, `move_crm_lead` or `set_crm_lead_outcome` to close as won or lost. `get_bowtie_funnel` sums up the whole journey.
- **Notes and tasks:** `add_lead_note`, `create_lead_task`, `list_tasks`.
- **Conversations:** `list_conversations` and `get_conversation`, then `send_message` or `schedule_message`. Show the text to the owner before sending.
- **Follow-up:** `list_flows` shows the sequences that exist. `enroll_lead_in_flow` puts a lead in one, `get_lead_followup` shows where the lead is, `cancel_lead_followups` stops it and `set_lead_ai_paused` pauses the AI agent for that lead.
- **Official API:** `list_official_templates`, then `send_official_template`. Only templates approved by Meta go out.

## Limits and payment

- The owner does what needs their hand: the pairing code and paying.
- Never pay for anything. To upgrade, call `create_subscription_link` with the plan the owner chose and hand over the link.
- A read-only connection only has the lookup tools. Tools that write or send are not listed.
- Accounts on the free trial have small limits; tool errors say what is left and which plan solves it.
- Phone numbers are Brazilian (country code 55).
