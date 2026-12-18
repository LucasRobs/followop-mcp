# Followop MCP

Vendas pelo WhatsApp pra empresas no Brasil, operadas do começo ao fim por um agente de IA.

A Followop é uma plataforma brasileira de vendas pelo WhatsApp. O servidor MCP entrega ao agente o ciclo inteiro de venda num lugar só: o número de WhatsApp, a IA que responde os leads, as sequências de follow-up que param quando o lead responde, os templates da API oficial da Meta, os eventos do gateway de pagamento (Hotmart, Kiwify, Eduzz, Stripe), o CRM, os lembretes em grupo e as reuniões com resumo.

```
https://pay.followop.com.br/followop/mcp
```

- **Entrada:** OAuth (Claude, ChatGPT e outros) ou chave de API `fop_`
- **Ferramentas:** 110, todas anotadas. Lista em [TOOLS.md](TOOLS.md)
- **Conjunto essencial:** `https://pay.followop.com.br/followop/mcp/core` traz 30 ferramentas do dia a dia de vendas, com a mesma conta e a mesma entrada. É o endereço pra clientes que trabalham melhor com poucas ferramentas, como o ChatGPT
- **Somente leitura:** chave criada como somente leitura no painel, aplicativo que pede o escopo `followop.read`, ou o dono escolhendo Somente leitura na tela de autorização. A conexão recebe só as 44 ferramentas de consulta
- **Ainda sem conta:** o MCP público `https://pay.followop.com.br/followop/mcp/public` abre o teste grátis
- **Teste grátis:** 14 dias, sem cartão, 1 número, 300 mensagens, campanha de até 50 contatos
- **Documentação:** https://www.followop.com.br/para-agentes

## O que o agente faz

Abre a conta, conecta o número gerando o código de pareamento, treina a IA que atende no WhatsApp, monta as sequências, liga o webhook do gateway, cria e agenda templates oficiais, prepara campanhas, configura lembretes de grupo, trabalha o CRM (quadros, leads, notas, tarefas, reuniões) e entrega o link de assinatura quando o dono escolhe o plano.

## O que fica com o dono da conta

1. Repassar o código de 6 dígitos que chega no WhatsApp ao abrir a conta
2. Digitar o código de pareamento no celular pra conectar o número
3. Pagar o plano pelo link, se quiser continuar depois do teste

O agente nunca paga.

## Como conectar

Passo a passo de cada cliente (Claude, Claude Code, ChatGPT, Cursor, Grok, Perplexity, n8n): https://www.followop.com.br/conectar

Exemplos prontos na pasta [examples](examples). Pra Meta Muse, o texto pra colar no chat está em [examples/muse.md](examples/muse.md).

## Planos

| Plano | Preço por mês | Números | Mensagens | Atendimentos da IA | Quadros no CRM |
|---|---|---|---|---|---|
| Aceleração | R$ 297 | 1 | 5.000 | 600 | 1 |
| Growth | R$ 590 | 3 | 20.000 | 2.500 | 2 |
| Scale Up | R$ 1.290 | 10 | 50.000 | 6.000 | até 12 |

Detalhes em https://www.followop.com.br/precos

## Suporte

WhatsApp: https://wa.me/5588997189036
