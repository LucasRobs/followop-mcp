---
name: followop-whatsapp-sales
description: Use when the user sells over WhatsApp in Brazil and wants to set up or run it with Followop - the AI agent that answers leads, follow-up sequences, Meta official templates, broadcasts, Hotmart, Kiwify, Eduzz or Stripe funnels, group reminders, or working leads in the CRM.
---

# Followop: WhatsApp sales in Brazil

Followop's tools, guides and prompts are written in Portuguese. Keep talking to the user in their own language.

## Start

1. Call `get_account` to see the account, the plan, the limits and the plans on sale. Then `list_instances` to see the WhatsApp numbers.
2. No number connected yet: call `connect_whatsapp_lite` with the owner's mobile number. The owner types the pairing code in WhatsApp (Linked devices, Link with phone number). Then call `check_whatsapp_connection`.
3. Before building a funnel, read the resource `followop://guia/visao-geral`. Before Meta templates, `followop://guia/templates-oficiais`. Before groups, `followop://guia/grupos-lembretes`.

## Common jobs

- **AI agent on WhatsApp:** `create_assistant`, then `set_instance_assistant`.
- **Abandoned cart or unpaid Pix:** `configure_instance_webhook` first (it returns the URL to paste in the payment gateway), then `create_flow` and `create_trigger`.
- **Leads:** `get_lead_card` and `get_lead_timeline`, then notes, tasks, meetings or closing as won or lost.
- **Broadcasts:** `create_campaign` prepares the list; on the official API, only approved templates go out.

## Limits and payment

- The owner does what needs their hand: the pairing code, the Meta signup, pasting the webhook URL in the gateway, and paying.
- Never pay for anything. To upgrade, call `create_subscription_link` with the plan the owner chose and hand over the link.
- Accounts on the free trial have small limits; tool errors say what is left and which plan solves it.
- Phone numbers are Brazilian (country code 55).
