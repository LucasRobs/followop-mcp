# Followop on Meta Muse

Muse has no form for custom connectors. You ask for one in a chat and give it the server URL. Paste this:

```
Build a custom connector to Followop, the WhatsApp sales platform I use.
Its MCP server is https://pay.followop.com.br/followop/mcp (Streamable HTTP, OAuth sign-in with dynamic client registration).
Connect to it, take me through the sign-in in the secure flow, then call get_account and list_instances and show me the result.
Save it as a reusable skill so you can use Followop from any future conversation.
Don't send any WhatsApp message yet.
```

If Muse asks for a key instead of opening the sign-in, create one at https://www.followop.com.br/mcp and paste it in Muse's secure credentials prompt, not in the chat.

No Followop account yet? Ask Muse to use the public server first:

```
Use the MCP server https://pay.followop.com.br/followop/mcp/public (no login) to open a Followop free trial for me.
Ask me for my name, email and WhatsApp number, call start_account_signup, then ask me for the 6-digit code I receive on WhatsApp and call confirm_account_signup.
```

Followop serves the Brazilian market: the WhatsApp number has to be a Brazilian mobile number.
