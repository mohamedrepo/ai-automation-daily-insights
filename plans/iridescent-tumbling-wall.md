# Plan: X (Twitter) Search → Summarize with LM Studio → Send to Telegram

## Context
The user wants an n8n workflow that continuously monitors X (formerly Twitter) for new posts matching a **search query**, automatically summarizes each post using **LM Studio** (FP16 model) and sends the summary to a **Telegram** chat. The user already has a Telegram bot token and chat ID, and an LM Studio API endpoint with model name. They need guidance on obtaining an X API Bearer Token.

## Requirements & Constraints
- Use only n8n core nodes and documented patterns – no unsupported modules.
- All credentials must be stored as environment variables (`$env.*`).
- Summarization must call the LM Studio `/v1/completions` endpoint with the user‑provided model.
- The workflow must be robust: handle API errors, avoid duplicate processing, and respect rate limits.
- Provide clear instructions for the user to obtain the X API Bearer Token.

## High‑Level Architecture
```
Schedule Trigger (e.g., every 5 min)
   → HTTP Request (X Recent Search API)
   → Set (extract tweet IDs & text)
   → IF (new tweets?)
       → Code (call LM Studio summarization)
       → Telegram (sendMessage)
   → Error handling (optional Slack/Telegram alert)
```

## Detailed Implementation Steps
1. **Create Environment Variables** (user action)
   - `X_BEARER_TOKEN` – X API bearer token (see guidance below).
   - `TELEGRAM_BOT_TOKEN` – Telegram bot token.
   - `TELEGRAM_CHAT_ID` – Target chat ID.
   - `LM_STUDIO_ENDPOINT` – Base URL of LM Studio (e.g., `http://localhost:1234/v1/completions`).
   - `LM_MODEL` – Model name (e.g., `llama-2-7b-chat-fp16`).
   - `X_SEARCH_QUERY` – The search query string (e.g., `"#AI"`).
   - `X_LAST_SEEN_ID` – Optional persisted variable to track the newest tweet processed (can be stored in workflow static data).

2. **Schedule Trigger**
   - Node type: `n8n-nodes-base.scheduleTrigger`.
   - Cron: `*/5 * * * *` (every 5 minutes) or user‑defined interval.
   - Output: triggers execution of the pipeline.

3. **HTTP Request – X Recent Search**
   - Node type: `n8n-nodes-base.httpRequest`.
   - Method: `GET`.
   - URL: `https://api.x.com/2/tweets/search/recent?query={{$env.X_SEARCH_QUERY}}&tweet.fields=text,author_id,created_at&max_results=10`.
   - Authentication: **Bearer Token** – Header `Authorization: Bearer {{$env.X_BEARER_TOKEN}}`.
   - Response Format: JSON.
   - Store response in `items`.

4. **Set Node – Extract Relevant Fields**
   - Node type: `n8n-nodes-base.set`.
   - For each item, keep:
     - `tweetId` → `{{$json.id}}`
     - `text` → `{{$json.text}}`
   - Optionally filter out tweets with `id` ≤ `{{$env.X_LAST_SEEN_ID}}` using an IF node.

5. **IF Node – New Tweets?**
   - Condition: `{{$json.tweetId}} > {{$env.X_LAST_SEEN_ID}}` (numeric comparison).
   - **True** branch proceeds to summarization; **False** branch ends workflow.
   - After processing, update `X_LAST_SEEN_ID` via **Set** node (or workflow static data) to the highest `tweetId` processed.

6. **Code Node – Summarize via LM Studio**
   - Node type: `n8n-nodes-base.code` (JavaScript).
   - Use built‑in `$helpers.httpRequest` to POST to LM Studio.
   - Sample code (replace placeholders with env vars):
   ```javascript
   const prompt = `Summarize the following tweet in one concise sentence:\n\n"${$json.text}"`;
   const response = await $helpers.httpRequest({
     method: 'POST',
     url: `${$env.LM_STUDIO_ENDPOINT}`,
     headers: { 'Content-Type': 'application/json' },
     body: {
       model: $env.LM_MODEL,
       prompt: prompt,
       max_tokens: 60,
       temperature: 0.7,
     },
   });
   // LM Studio returns { choices: [{ text: "..." }] }
   const summary = response.choices?.[0]?.text?.trim();
   return [{ json: { tweetId: $json.tweetId, summary } }];
   ```
   - Output: `summary` field.

7. **Telegram Node – Send Summary**
   - Node type: `n8n-nodes-base.telegram`.
   - Resource: `Message` → Operation: `Send`.
   - Bot Token: `{{$env.TELEGRAM_BOT_TOKEN}}`.
   - Chat ID: `{{$env.TELEGRAM_CHAT_ID}}`.
   - Text: `{{"🧩 Summary of tweet " + $json.tweetId + ":\n" + $json.summary}}`.

8. **Error Handling (Optional)**
   - Add a **Error Trigger** node that catches errors from any previous node.
   - Connect to a Telegram node (or Slack) to notify the user of failures.

9. **Validation Steps**
   - Run `validate_node` (minimal) on each node after configuration.
   - Run `validate_workflow` on the final workflow.
   - Test manually by triggering the schedule once and inspecting the Telegram chat.

## Guidance for Obtaining X API Bearer Token
1. Sign up for a **Twitter Developer Account** at https://developer.twitter.com/.
2. Create a **Project & App**.
3. In the App settings, navigate to **Keys and tokens**.
4. Generate a **Bearer Token** (OAuth 2.0 Bearer Token) – copy it.
5. Add the token to your n8n environment variables (`X_BEARER_TOKEN`).
   - In the n8n UI: *Settings → Environment Variables* or add to `.env` file.
6. Ensure the token has the **Tweet read** permission (e.g., `Read` access for recent search).

## Verification & Testing
- **Unit Test**: Use n8n’s built‑in **Execute Workflow** button after manual trigger.
- **End‑to‑End**: Let the schedule run, verify that new tweets matching the query appear in Telegram as concise summaries.
- **Rate‑limit check**: X API allows 450 requests per 15 min for recent search – the 5‑minute interval stays well within limits.
- **LM Studio**: Confirm the endpoint returns a JSON with `choices[0].text`. Adjust `max_tokens` if summaries are truncated.

## Files to Modify / Create
- **Workflow JSON** – will be created via n8n UI or `n8n_create_workflow` API.
- No existing project files need editing; all configuration is done inside the workflow and environment variables.

## Next Steps for the User
1. Set the required environment variables (including obtaining the X Bearer Token).
2. Open n8n, create a new workflow, and add the nodes as described.
3. Follow the node configuration snippets above.
4. Validate and test the workflow.
5. Adjust the schedule interval or query as needed.

---
*All node parameters are explicitly set – no defaults are relied upon.*
