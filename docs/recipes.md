# Recipes: what an agent builds on Followop

Each recipe says who it's for, the tool order and what stays with the owner. The ones with a ready-made prompt show up as commands in the Claude connector. Before any of them, `get_account` and `list_instances`.

## Recover abandoned carts and unpaid Pix

For anyone selling on Hotmart, Kiwify, Eduzz or Stripe and losing sales at checkout. Ready-made prompt: `implantar_funil_recuperacao`.

1. `create_flow` with 3 or 4 messages (a few minutes later, a few hours, 1 day, 2 days), stopping when the lead replies
2. `configure_instance_webhook` with each event's message, and `set_followup_automation`: cart abandoned and Pix generated enter the sequence, purchase approved cancels it
3. To capture the phone before checkout: `create_form` tied to the sequence and `get_form_embed_code` to hand over the HTML

The owner pastes the webhook URL into the gateway and, if using the form, puts the HTML on the page.

## AI agent on WhatsApp

For anyone getting a lot of messages who wants an answer right away. Ready-made prompt: `implantar_atendimento_ia`.

1. Read the guide `followop://guia/treinamento-agente`
2. `create_assistant` with the training (company, offer, tone, common questions, when to call a person)
3. `set_instance_assistant` to turn it on for the number
4. `create_quick_reply` with the answers the team uses most and `create_trigger` so "SAIR" goes to the blocklist

When someone on the team takes over a lead, `set_lead_ai_paused` pauses the AI for that lead only.

## Group with a weekly live session reminder

For anyone running a live session or class every week who wants the group to show up. Ready-made prompt: `configurar_lembretes_grupo`.

1. `connect_group` with the invite link, the welcome message and the number that sends reminders
2. `set_group_events` with the event's day and time and the reminders (for example, the day before, 2 hours before, 10 minutes before and when it goes live)
3. `list_group_signals` to see who joined and left

If the reminders go out on the official API, create the templates first (recipe below).

## Broadcast through the official API with an approved template

For anyone who needs to start conversations on Meta's official API. Ready-made prompt: `criar_template_oficial`.

1. `create_official_template` (Meta approves within minutes or up to 24 hours)
2. `list_official_templates` until it shows as approved
3. `create_campaign` with the template and each contact's values, or `send_official_template` for a single contact
4. `get_template_metrics` and `get_campaign_sends` to follow results

The owner clicks Start on the campaign.

## Daily lead follow-up round

For anyone with salespeople who wants no lead going cold. Ready-made prompt: `acompanhar_leads`.

1. `list_tasks` with what's due today or overdue
2. `get_lead_card` and `get_lead_timeline` for each lead on the list
3. `add_lead_note` with the summary and next step, `create_lead_task` for the next action, `move_crm_lead` when the stage changes

## Meeting reviewed and card updated

For anyone who sells in meetings. Ready-made prompt: `revisar_reuniao`.

1. `list_meetings` and `get_meeting` with the transcript
2. `summarize_meeting` and `analyze_meeting` (SPIN, BANT or one of the account's trainings)
3. `generate_lead_insights` to update notes and opportunities, and `set_crm_lead_outcome` if the deal was won or lost

## Post-sale board that receives the sales

For anyone who needs to onboard, retain and renew. Guide: `followop://guia/quadros-e-bowtie`.

1. `create_crm_board` with the post-sale stages and an entry watching the sales board's wins
2. From then on, every won deal (including a purchase approved by the gateway) lands on the post-sale board on its own
3. `get_bowtie_funnel` shows volume, value, time stalled and conversion at each step, before and after the sale
