#!/bin/bash
# Open a Followop free trial over plain HTTP (the same flow the public MCP tools run).
# 1) asks Followop to send a 6-digit code to the owner's WhatsApp
# 2) confirms the code and prints the fop_ API key and the dashboard sign-in link
set -euo pipefail
BASE="https://pay.followop.com.br/followop/mcp"
read -r -p "Name: " NAME
read -r -p "Email: " EMAIL
read -r -p "WhatsApp with area code (Brazil): " PHONE

START=$(curl -fsS -X POST "$BASE/signup" -H "Content-Type: application/json" \
  --data "$(printf '{"name":"%s","email":"%s","whatsapp":"%s","source":"script"}' "$NAME" "$EMAIL" "$PHONE")")
echo "$START"
SIGNUP_ID=$(printf '%s' "$START" | sed -n 's/.*"signupId":"\([^"]*\)".*/\1/p')

read -r -p "6-digit code received on WhatsApp: " CODE
curl -fsS -X POST "$BASE/signup/verify" -H "Content-Type: application/json" \
  --data "$(printf '{"signupId":"%s","code":"%s"}' "$SIGNUP_ID" "$CODE")"
echo
echo "Use the apiKey above as: Authorization: Bearer fop_... on $BASE"
