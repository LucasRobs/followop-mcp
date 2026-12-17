# Followop MCP tools (110)

Server: `https://pay.followop.com.br/followop/mcp` (version 1.8.1). Titles are shown as the server returns them, in Portuguese.

## How tools are classified

Every tool carries MCP annotations (`readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`). The Class column below is derived from them: 44 Read, 34 Write, 32 Sensitive write.

- **Read:** retrieves information from the account. Changes nothing.
- **Write:** creates or changes data inside the Followop account (a lead, a note, a sequence, a draft campaign). Nothing leaves the account.
- **Sensitive write:** deletes, cancels or overwrites something, or reaches outside the account: sends or schedules a WhatsApp message, enrolls a lead in a sequence that will message them, registers a template with Meta, joins a group, starts connecting a number, books or cancels a meeting, or creates a checkout link. Clients should ask the user every time.

No tool moves money. `create_subscription_link` returns a Stripe checkout link for a Followop plan; the account owner opens it and pays.

The public server `https://pay.followop.com.br/followop/mcp/public` (no login) has 4 more: `about_followop` and `list_plans` (Read), `start_account_signup` (Sensitive write: sends a 6-digit code to the owner's WhatsApp) and `confirm_account_signup` (Write: creates the trial account).

## Account, plans and subscription link

| Tool | What it does | Class |
|---|---|---|
| `list_plans` | Planos e preços da Followop | Read |
| `create_subscription_link` | Link de assinatura da conta | Sensitive write |
| `get_account` | Conta: visão geral | Read |

## WhatsApp numbers

| Tool | What it does | Class |
|---|---|---|
| `list_instances` | Instâncias WhatsApp | Read |
| `get_instance` | Detalhe da instância | Read |
| `set_instance_assistant` | Vincular treinamento à instância | Write |
| `configure_instance_webhook` | Configurar webhook de eventos da instância | Write |
| `set_followup_automation` | Automação de follow-up por evento | Write |

## Connecting a number

| Tool | What it does | Class |
|---|---|---|
| `connect_whatsapp_lite` | Conectar número pela API não oficial (código de pareamento) | Sensitive write |
| `check_whatsapp_connection` | Conferir se o número conectou | Sensitive write |
| `connect_whatsapp_official` | Conectar número oficial (WhatsApp Business) | Sensitive write |

## AI that answers on WhatsApp (training)

| Tool | What it does | Class |
|---|---|---|
| `list_assistants` | Treinamentos de IA | Read |
| `get_assistant` | Detalhe do treinamento | Read |
| `create_assistant` | Criar treinamento de IA | Write |
| `update_assistant` | Atualizar treinamento de IA | Write |
| `delete_assistant` | Excluir treinamento | Sensitive write |

## Follow-up sequences

| Tool | What it does | Class |
|---|---|---|
| `list_flows` | Sequências de follow-up | Read |
| `get_flow` | Detalhe da sequência | Read |
| `create_flow` | Criar sequência de follow-up | Write |
| `update_flow` | Atualizar sequência | Write |
| `delete_flow` | Excluir sequência | Sensitive write |

## Enrolling leads and sending messages

| Tool | What it does | Class |
|---|---|---|
| `get_lead_followup` | Follow-up do lead | Read |
| `enroll_lead_in_flow` | Inscrever lead em sequência | Sensitive write |
| `cancel_lead_followups` | Cancelar follow-ups do lead | Sensitive write |
| `schedule_message` | Agendar mensagem avulsa | Sensitive write |
| `send_message` | Enviar mensagem agora | Sensitive write |

## Capture forms

| Tool | What it does | Class |
|---|---|---|
| `list_forms` | Formulários de captura | Read |
| `get_form` | Detalhe do formulário | Read |
| `create_form` | Criar formulário de captura | Write |
| `update_form` | Atualizar formulário | Write |
| `delete_form` | Excluir formulário | Sensitive write |
| `get_form_embed_code` | HTML do formulário e contrato de integração | Read |
| `list_form_submissions` | Envios do formulário | Read |

## Meta official API templates

| Tool | What it does | Class |
|---|---|---|
| `list_official_templates` | Templates da API oficial | Read |
| `get_official_template` | Detalhe do template oficial | Read |
| `create_official_template` | Criar template da API oficial | Sensitive write |
| `sync_official_template` | Registrar template da Meta no Followop | Sensitive write |
| `send_official_template` | Enviar template oficial agora | Sensitive write |
| `schedule_official_template` | Agendar template oficial | Sensitive write |
| `get_template_metrics` | Métricas dos templates | Read |
| `get_template_send_history` | Histórico de envios do template | Read |

## Broadcast campaigns

| Tool | What it does | Class |
|---|---|---|
| `list_campaigns` | Campanhas de envio em massa | Read |
| `get_campaign` | Detalhe da campanha | Read |
| `create_campaign` | Criar campanha de envio em massa | Write |
| `get_campaign_sends` | Resultado dos envios da campanha (API oficial) | Read |
| `delete_campaign` | Excluir campanha | Sensitive write |

## WhatsApp groups and reminders

| Tool | What it does | Class |
|---|---|---|
| `list_groups` | Grupos conectados | Read |
| `get_group` | Detalhe do grupo | Read |
| `connect_group` | Conectar grupo pelo link de convite | Sensitive write |
| `update_group` | Atualizar grupo | Write |
| `set_group_events` | Configurar eventos e lembretes do grupo | Sensitive write |
| `delete_group` | Desconectar grupo | Sensitive write |
| `list_group_signals` | Entradas e saídas do grupo | Read |

## Triggers and blocklist

| Tool | What it does | Class |
|---|---|---|
| `list_triggers` | Gatilhos de mensagem | Read |
| `create_trigger` | Criar gatilho de mensagem | Write |
| `update_trigger` | Atualizar gatilho | Write |
| `delete_trigger` | Excluir gatilho | Sensitive write |
| `list_blacklist` | Lista negra | Read |
| `add_to_blacklist` | Bloquear telefone | Write |
| `remove_from_blacklist` | Desbloquear telefone | Sensitive write |

## Quick replies

| Tool | What it does | Class |
|---|---|---|
| `list_quick_replies` | Mensagens rápidas do Inbox | Read |
| `create_quick_reply` | Criar mensagem rápida | Write |
| `update_quick_reply` | Atualizar mensagem rápida | Write |
| `delete_quick_reply` | Excluir mensagem rápida | Sensitive write |

## Conversations (inbox)

| Tool | What it does | Class |
|---|---|---|
| `list_conversations` | Conversas do Inbox | Read |
| `get_conversation` | Mensagens de uma conversa | Read |
| `set_lead_ai_paused` | Pausar/retomar a IA para um lead | Write |

## CRM leads

| Tool | What it does | Class |
|---|---|---|
| `list_crm_stages` | Etapas do CRM | Read |
| `create_crm_stage` | Criar etapa do CRM | Write |
| `search_crm_leads` | Buscar leads no CRM | Read |
| `get_crm_lead` | Lead do CRM | Read |
| `create_crm_lead` | Criar lead no CRM | Write |
| `update_crm_lead` | Atualizar lead | Write |
| `move_crm_lead` | Mover lead de etapa | Write |
| `set_crm_lead_outcome` | Marcar negócio como ganho/perdido | Write |
| `list_closed_crm_leads` | Negócios encerrados (ganhos e perdidos) | Read |
| `reopen_crm_lead` | Reabrir negócio encerrado | Write |
| `delete_crm_lead` | Excluir lead do CRM | Sensitive write |

## CRM boards and bowtie funnel

| Tool | What it does | Class |
|---|---|---|
| `list_crm_boards` | Quadros do CRM | Read |
| `create_crm_board` | Criar quadro do CRM | Write |
| `update_crm_board` | Alterar quadro do CRM | Write |
| `delete_crm_board` | Excluir quadro do CRM | Sensitive write |
| `update_crm_stage` | Alterar etapa do CRM | Write |
| `delete_crm_stage` | Excluir etapa do CRM | Sensitive write |
| `get_lead_journey` | Jornada do lead pelos quadros | Read |
| `get_bowtie_funnel` | Funil bowtie (jornada completa da conta) | Read |

## Lead card

| Tool | What it does | Class |
|---|---|---|
| `get_lead_card` | Card do lead (visão completa) | Read |
| `get_lead_timeline` | Histórico do lead (linha do tempo) | Read |

## Notes and tasks

| Tool | What it does | Class |
|---|---|---|
| `add_lead_note` | Registrar nota no lead | Write |
| `update_lead_note` | Editar nota do lead | Write |
| `delete_lead_note` | Excluir nota do lead | Sensitive write |
| `list_tasks` | Tarefas (de um lead ou da conta) | Read |
| `create_lead_task` | Criar tarefa no lead | Write |
| `update_lead_task` | Atualizar tarefa do lead | Write |
| `delete_lead_task` | Excluir tarefa do lead | Sensitive write |

## Meetings (Google Meet)

| Tool | What it does | Class |
|---|---|---|
| `get_meetings_status` | Reuniões: o que está conectado | Read |
| `list_meetings` | Reuniões (de um lead ou da conta) | Read |
| `get_meeting` | Detalhe da reunião | Read |
| `get_calendar_availability` | Horários livres na agenda | Read |
| `schedule_meeting` | Agendar reunião (Google Meet) | Sensitive write |
| `cancel_meeting` | Cancelar reunião | Sensitive write |
| `link_meeting_to_lead` | Vincular reunião a um lead | Write |
| `unlink_meeting_from_lead` | Tirar o lead de uma reunião transcrita | Sensitive write |
| `attach_meet_link` | Ligar um link do Meet a um lead | Write |

## AI summaries and insights

| Tool | What it does | Class |
|---|---|---|
| `get_ai_options` | IA do card: opções e uso | Read |
| `summarize_meeting` | Resumir reunião | Write |
| `analyze_meeting` | Analisar reunião | Write |
| `delete_meeting_analysis` | Excluir análise de reunião | Sensitive write |
| `generate_lead_insights` | Leitura do cliente pela IA (observações e oportunidades) | Sensitive write |

## Team activity history

| Tool | What it does | Class |
|---|---|---|
| `list_team_activity` | Atividade: quem fez o quê | Read |

## Errors, limits and status

- A tool that fails returns `isError: true` with a message that says what to do next (for example which plan fits, or how many trial messages are left).
- Accounts on the free trial: 1 WhatsApp number, 300 messages in total, campaigns up to 50 contacts, 14 days.
- CRM boards per plan: 1 on Aceleração, 2 on Growth (sales and post-sale), up to 12 on Scale Up. `list_plans` shows it.
- Plan limits (numbers, messages and AI conversations per month) are in `get_account`.
- Sign-up is rate limited per phone number and per IP address. Codes expire in 15 minutes.
- `create_campaign` prepares a broadcast; the owner starts it in the dashboard.
- Meta approves official templates in a few minutes to 24 hours; `sync_official_template` reads the status. Only approved templates can be sent.

## Guides and prompts

Resources the server offers on connect: `followop://guia/visao-geral`, `followop://guia/treinamento-agente`, `followop://guia/funil-recuperacao`, `followop://guia/contrato-webhook`, `followop://guia/templates-oficiais`, `followop://guia/grupos-lembretes`, `followop://guia/card-do-lead`, `followop://guia/quadros-e-bowtie`.

Prompts: `implantar_funil_recuperacao`, `implantar_atendimento_ia`, `criar_template_oficial`, `configurar_lembretes_grupo`, `acompanhar_leads`, `revisar_reuniao`.
