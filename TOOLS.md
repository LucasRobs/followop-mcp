# Followop MCP tools (110)

Server: `https://pay.followop.com.br/followop/mcp` (version 1.8.0). Titles are shown as the server returns them, in Portuguese.

Every tool carries MCP annotations. `get_*`, `list_*` and `search_*` are read-only. `delete_*`, cancelling and overwriting are destructive. Sending messages, registering templates with Meta, joining groups, connecting numbers and creating a checkout link are open-world.

The public server `https://pay.followop.com.br/followop/mcp/public` (no login) has 4 more: `about_followop`, `list_plans`, `start_account_signup`, `confirm_account_signup`.

## Account, plans and subscription link

| Tool | What it does |
|---|---|
| `list_plans` | Planos e preços da Followop |
| `create_subscription_link` | Link de assinatura da conta |
| `get_account` | Conta: visão geral |

## WhatsApp numbers

| Tool | What it does |
|---|---|
| `list_instances` | Instâncias WhatsApp |
| `get_instance` | Detalhe da instância |
| `set_instance_assistant` | Vincular treinamento à instância |
| `configure_instance_webhook` | Configurar webhook de eventos da instância |
| `set_followup_automation` | Automação de follow-up por evento |

## Connecting a number

| Tool | What it does |
|---|---|
| `connect_whatsapp_lite` | Conectar número pela API não oficial (código de pareamento) |
| `check_whatsapp_connection` | Conferir se o número conectou |
| `connect_whatsapp_official` | Conectar número oficial (WhatsApp Business) |

## AI that answers on WhatsApp (training)

| Tool | What it does |
|---|---|
| `list_assistants` | Treinamentos de IA |
| `get_assistant` | Detalhe do treinamento |
| `create_assistant` | Criar treinamento de IA |
| `update_assistant` | Atualizar treinamento de IA |
| `delete_assistant` | Excluir treinamento |

## Follow-up sequences

| Tool | What it does |
|---|---|
| `list_flows` | Sequências de follow-up |
| `get_flow` | Detalhe da sequência |
| `create_flow` | Criar sequência de follow-up |
| `update_flow` | Atualizar sequência |
| `delete_flow` | Excluir sequência |

## Enrolling leads and sending messages

| Tool | What it does |
|---|---|
| `get_lead_followup` | Follow-up do lead |
| `enroll_lead_in_flow` | Inscrever lead em sequência |
| `cancel_lead_followups` | Cancelar follow-ups do lead |
| `schedule_message` | Agendar mensagem avulsa |
| `send_message` | Enviar mensagem agora |

## Capture forms

| Tool | What it does |
|---|---|
| `list_forms` | Formulários de captura |
| `get_form` | Detalhe do formulário |
| `create_form` | Criar formulário de captura |
| `update_form` | Atualizar formulário |
| `delete_form` | Excluir formulário |
| `get_form_embed_code` | HTML do formulário e contrato de integração |
| `list_form_submissions` | Envios do formulário |

## Meta official API templates

| Tool | What it does |
|---|---|
| `list_official_templates` | Templates da API oficial |
| `get_official_template` | Detalhe do template oficial |
| `create_official_template` | Criar template da API oficial |
| `sync_official_template` | Registrar template da Meta no Followop |
| `send_official_template` | Enviar template oficial agora |
| `schedule_official_template` | Agendar template oficial |
| `get_template_metrics` | Métricas dos templates |
| `get_template_send_history` | Histórico de envios do template |

## Broadcast campaigns

| Tool | What it does |
|---|---|
| `list_campaigns` | Campanhas de envio em massa |
| `get_campaign` | Detalhe da campanha |
| `create_campaign` | Criar campanha de envio em massa |
| `get_campaign_sends` | Resultado dos envios da campanha (API oficial) |
| `delete_campaign` | Excluir campanha |

## WhatsApp groups and reminders

| Tool | What it does |
|---|---|
| `list_groups` | Grupos conectados |
| `get_group` | Detalhe do grupo |
| `connect_group` | Conectar grupo pelo link de convite |
| `update_group` | Atualizar grupo |
| `set_group_events` | Configurar eventos e lembretes do grupo |
| `delete_group` | Desconectar grupo |
| `list_group_signals` | Entradas e saídas do grupo |

## Triggers and blocklist

| Tool | What it does |
|---|---|
| `list_triggers` | Gatilhos de mensagem |
| `create_trigger` | Criar gatilho de mensagem |
| `update_trigger` | Atualizar gatilho |
| `delete_trigger` | Excluir gatilho |
| `list_blacklist` | Lista negra |
| `add_to_blacklist` | Bloquear telefone |
| `remove_from_blacklist` | Desbloquear telefone |

## Quick replies

| Tool | What it does |
|---|---|
| `list_quick_replies` | Mensagens rápidas do Inbox |
| `create_quick_reply` | Criar mensagem rápida |
| `update_quick_reply` | Atualizar mensagem rápida |
| `delete_quick_reply` | Excluir mensagem rápida |

## Conversations (inbox)

| Tool | What it does |
|---|---|
| `list_conversations` | Conversas do Inbox |
| `get_conversation` | Mensagens de uma conversa |
| `set_lead_ai_paused` | Pausar/retomar a IA para um lead |

## CRM leads

| Tool | What it does |
|---|---|
| `list_crm_stages` | Etapas do CRM |
| `create_crm_stage` | Criar etapa do CRM |
| `search_crm_leads` | Buscar leads no CRM |
| `get_crm_lead` | Lead do CRM |
| `create_crm_lead` | Criar lead no CRM |
| `update_crm_lead` | Atualizar lead |
| `move_crm_lead` | Mover lead de etapa |
| `set_crm_lead_outcome` | Marcar negócio como ganho/perdido |
| `list_closed_crm_leads` | Negócios encerrados (ganhos e perdidos) |
| `reopen_crm_lead` | Reabrir negócio encerrado |
| `delete_crm_lead` | Excluir lead do CRM |

## CRM boards and bowtie funnel

| Tool | What it does |
|---|---|
| `list_crm_boards` | Quadros do CRM |
| `create_crm_board` | Criar quadro do CRM |
| `update_crm_board` | Alterar quadro do CRM |
| `delete_crm_board` | Excluir quadro do CRM |
| `update_crm_stage` | Alterar etapa do CRM |
| `delete_crm_stage` | Excluir etapa do CRM |
| `get_lead_journey` | Jornada do lead pelos quadros |
| `get_bowtie_funnel` | Funil bowtie (jornada completa da conta) |

## Lead card

| Tool | What it does |
|---|---|
| `get_lead_card` | Card do lead (visão completa) |
| `get_lead_timeline` | Histórico do lead (linha do tempo) |

## Notes and tasks

| Tool | What it does |
|---|---|
| `add_lead_note` | Registrar nota no lead |
| `update_lead_note` | Editar nota do lead |
| `delete_lead_note` | Excluir nota do lead |
| `list_tasks` | Tarefas (de um lead ou da conta) |
| `create_lead_task` | Criar tarefa no lead |
| `update_lead_task` | Atualizar tarefa do lead |
| `delete_lead_task` | Excluir tarefa do lead |

## Meetings (Google Meet)

| Tool | What it does |
|---|---|
| `get_meetings_status` | Reuniões: o que está conectado |
| `list_meetings` | Reuniões (de um lead ou da conta) |
| `get_meeting` | Detalhe da reunião |
| `get_calendar_availability` | Horários livres na agenda |
| `schedule_meeting` | Agendar reunião (Google Meet) |
| `cancel_meeting` | Cancelar reunião |
| `link_meeting_to_lead` | Vincular reunião a um lead |
| `unlink_meeting_from_lead` | Tirar o lead de uma reunião transcrita |
| `attach_meet_link` | Ligar um link do Meet a um lead |

## AI summaries and insights

| Tool | What it does |
|---|---|
| `get_ai_options` | IA do card: opções e uso |
| `summarize_meeting` | Resumir reunião |
| `analyze_meeting` | Analisar reunião |
| `delete_meeting_analysis` | Excluir análise de reunião |
| `generate_lead_insights` | Leitura do cliente pela IA (observações e oportunidades) |

## Team activity history

| Tool | What it does |
|---|---|
| `list_team_activity` | Atividade: quem fez o quê |

## Guides and prompts

Resources the server offers on connect: `followop://guia/visao-geral`, `followop://guia/treinamento-agente`, `followop://guia/funil-recuperacao`, `followop://guia/contrato-webhook`, `followop://guia/templates-oficiais`, `followop://guia/grupos-lembretes`, `followop://guia/card-do-lead`, `followop://guia/quadros-e-bowtie`.

Prompts: `implantar_funil_recuperacao`, `implantar_atendimento_ia`, `criar_template_oficial`, `configurar_lembretes_grupo`, `acompanhar_leads`, `revisar_reuniao`.
