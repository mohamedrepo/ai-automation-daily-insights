#!/bin/bash
# OpenRouter API Connection Test
# This script tests the OpenRouter API connection to diagnose authorization issues

echo "🔍 OpenRouter API Connection Test"
echo "=================================="

# Check if API key is provided
if [ -z "$1" ]; then
    echo "❌ Usage: $0 <openrouter-api-key>"
    echo "   Example: $0 sk-or-v1-1234567890abcdef"
    exit 1
fi

API_KEY="$1"
echo "✅ API Key provided (length: ${#API_KEY})"

# Test API connection
echo ""
echo "🌐 Testing API connection..."

RESPONSE=$(curl -s -w "\nHTTP_STATUS:%{http_code}" \
  -X POST \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://openrouter.ai/" \
  -H "X-Title: AI Insights Test" \
  -d '{
    "model": "openai/gpt-4o-mini",
    "messages": [
      {
        "role": "user",
        "content": "Hello, just testing the API connection. Please respond with: API connection successful!"
      }
    ],
    "max_tokens": 50
  }' \
  https://openrouter.ai/api/v1/chat/completions)

# Extract HTTP status and response body
HTTP_STATUS=$(echo "$RESPONSE" | grep "HTTP_STATUS:" | cut -d: -f2)
RESPONSE_BODY=$(echo "$RESPONSE" | sed '/HTTP_STATUS:/d')

echo "📊 HTTP Status: $HTTP_STATUS"

if [ "$HTTP_STATUS" = "200" ]; then
    echo "✅ API connection successful!"
    echo ""
    echo "📝 Response preview:"
    echo "$RESPONSE_BODY" | head -10
    echo "..."
    echo ""
    echo "🎉 Your OpenRouter API key is working correctly!"
    echo "   You can now import and run the AI insights workflow."
else
    echo "❌ API connection failed!"
    echo ""
    echo "🔍 Error details:"
    echo "$RESPONSE_BODY"
    echo ""
    echo "💡 Troubleshooting tips:"
    echo "   1. Check your API key is correct"
    echo "   2. Verify your OpenRouter account has credits"
    echo "   3. Ensure the API key has the right permissions"
    echo "   4. Try regenerating your API key on OpenRouter"
fi