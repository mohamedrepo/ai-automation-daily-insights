# AI Automation Agency Daily Insights Workflow

This n8n workflow automatically researches AI automation developments (with a focus on voice agents) and sends a professional HTML newsletter to your email every morning at 7:00 AM.

## Features

- **Scheduled Execution**: Runs automatically every morning at 7:00 AM
- **AI-Powered Research**: Uses OpenRouter with ChatGPT-4 for comprehensive research
- **Professional Newsletter**: Uses Anthropic Claude 3.5 Sonnet to create HTML-formatted newsletters
- **Automated Email Delivery**: Sends via Gmail integration

## Files Included

- **`daily-ai-insights-workflow.json`** - Manual trigger version for testing
- **`daily-ai-insights-workflow-scheduled.json`** - Scheduled version for production
- **`AI-Insights-Workflow-README.md`** - This setup guide

## Setup Instructions

### 1. Import the Workflow

**For Testing:** Import `daily-ai-insights-workflow.json` (Manual Trigger)
**For Production:** Import `daily-ai-insights-workflow-scheduled.json` (Scheduled)

### 2. Configure OpenRouter API

1. Sign up for an OpenRouter account at https://openrouter.ai/
2. Get your API key from the dashboard
3. In n8n, go to **Settings → Credentials**
4. Click **"Add Credential"**
5. Choose **"Custom API Token"** or **"HTTP Basic Auth"**
6. Name it **"openrouterApiKey"**
7. Add your OpenRouter API key as the token value
8. Save the credential

The workflow will automatically use this credential with the expression `{{$credentials.openrouterApiKey}}`.

### 3. Configure Gmail

1. In n8n, go to **Settings → Credentials**
2. Click **"Add Credential"**
3. Choose **"Gmail"**
4. Follow the OAuth flow to authorize n8n to send emails from your Gmail account
5. The credential will be automatically named and configured
6. Update the email address in the Gmail node if needed

### 4. Customize Settings

- **Timezone**: Update the Schedule Trigger timezone if needed
- **Email Address**: Change the recipient email in the Gmail node
- **Research Focus**: Modify the research prompt in the HTTP Request nodes
- **Newsletter Style**: Adjust the newsletter creation prompt

## Workflow Structure

```
Schedule Trigger (7:00 AM)
    ↓
Research API (OpenRouter + ChatGPT-4)
    ↓
Newsletter API (OpenRouter + Claude 3.5 Sonnet)
    ↓
Gmail Send
```

## Testing

1. **Import the manual version** first: `daily-ai-insights-workflow.json`

2. **Test Credentials First**: Click the "Test step" button on each node to verify:
   - OpenRouter API connection works
   - Gmail credentials are authorized

3. **Run Manual Test**: Click the "Execute Workflow" button to test the full flow

4. **Check Email**: Verify you receive the research results

5. **Switch to Scheduled**: Once testing works, import the scheduled version: `daily-ai-insights-workflow-scheduled.json`

**Note**: The workflow uses direct API calls to OpenRouter, so ensure your API key is properly configured.

## Customization Options

### Research Focus
Edit the research prompt in the "OpenRouter Research" node to change:
- Industries to focus on
- Types of developments to track
- Geographic regions
- Specific technologies

### Newsletter Style
Modify the newsletter prompt in the "OpenRouter Newsletter" node to change:
- Tone and style
- HTML formatting preferences
- Content structure
- Branding elements

### Schedule
Adjust the Schedule Trigger to change:
- Time of day
- Frequency (daily, weekly, etc.)
- Timezone

## Troubleshooting

### Common Issues

1. **OpenRouter API Errors**: Check your API key and credits
2. **Gmail Authentication**: Re-authorize Gmail credentials
3. **Timezone Issues**: Verify the schedule trigger timezone
4. **Email Not Received**: Check spam folder and Gmail settings

### Logs
Check the n8n execution logs for detailed error messages and API responses.

## Security Notes

- Store API keys securely in n8n credentials
- Never commit API keys to version control
- Regularly rotate API keys
- Monitor API usage and costs

## Cost Considerations

- OpenRouter charges per token used
- ChatGPT-4 research calls: ~200-400 tokens
- Claude newsletter generation: ~400-800 tokens
- Gmail: No additional costs
- Schedule: Runs once daily

Monitor your OpenRouter usage dashboard to track costs.