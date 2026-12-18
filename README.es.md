# Followop MCP

Ventas por WhatsApp para empresas en Brasil, operadas de principio a fin por un agente de IA.

Followop es una plataforma brasileña de ventas por WhatsApp. El servidor MCP le da al agente el ciclo completo de venta en un solo lugar: el número de WhatsApp, la IA que responde a los leads, las secuencias de seguimiento que se detienen cuando el lead responde, las plantillas de la API oficial de Meta, los eventos de la pasarela de pago (Hotmart, Kiwify, Eduzz, Stripe), el CRM, los recordatorios en grupos y las reuniones con resumen.

```
https://pay.followop.com.br/followop/mcp
```

- **Acceso:** OAuth (Claude, ChatGPT y otros) o clave de API `fop_`
- **Herramientas:** 110, todas anotadas. Lista en [TOOLS.md](TOOLS.md)
- **Conjunto esencial:** `https://pay.followop.com.br/followop/mcp/core` trae 30 herramientas del día a día de ventas, con la misma cuenta y el mismo acceso. Es la dirección para clientes que trabajan mejor con pocas herramientas, como ChatGPT
- **Solo lectura:** clave creada como solo lectura en el panel, aplicación que pide el alcance `followop.read`, o el dueño eligiendo "Somente leitura" en la pantalla de autorización. La conexión recibe solo las 44 herramientas de consulta
- **Sin cuenta todavía:** el MCP público `https://pay.followop.com.br/followop/mcp/public` abre la prueba gratis
- **Prueba gratis:** 14 días, sin tarjeta, 1 número, 300 mensajes, campañas de hasta 50 contactos
- **Documentación:** https://www.followop.com.br/es/para-agentes

## Qué hace el agente

Abre la cuenta, conecta el número generando el código de emparejamiento, entrena la IA que atiende por WhatsApp, arma las secuencias, conecta el webhook de la pasarela, crea y programa plantillas oficiales, prepara campañas, configura recordatorios de grupo, trabaja el CRM (tableros, leads, notas, tareas, reuniones) y entrega el enlace de suscripción cuando el dueño elige el plan.

## Qué queda para el dueño de la cuenta

1. Pasar el código de 6 dígitos que llega por WhatsApp al abrir la cuenta
2. Escribir el código de emparejamiento en el celular para conectar el número
3. Pagar el plan por el enlace, si quiere seguir después de la prueba

El agente nunca paga.

## Cómo conectar

Paso a paso por cliente: https://www.followop.com.br/es/conectar

Ejemplos listos en la carpeta [examples](examples). Para Meta Muse, el texto para pegar en el chat está en [examples/muse.md](examples/muse.md).

## Dónde funciona hoy

Followop está hecha para el mercado brasileño: los números de WhatsApp son de Brasil (código de país 55), los planes se cobran en reales y el panel está en portugués. Un agente en cualquier lugar puede operarla para una empresa que vende en Brasil.

## Soporte

WhatsApp: https://wa.me/5588997189036
