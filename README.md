# AI Automation Agency Daily Insights

🚀 **Automated AI Research & Newsletter System** - Get daily insights on AI automation developments delivered straight to your inbox!

This repository contains n8n workflows that automatically research the latest AI automation trends (with a focus on voice agents) and send professional newsletters via email every morning.

## 📋 What's Included

### Core Workflows
- **`daily-ai-insights-workflow.json`** - Manual trigger version for testing
- **`daily-ai-insights-workflow-scheduled.json`** - Production version with daily 7 AM automation

### Sync & Automation Scripts
- **`sync-to-github.ps1`** - PowerShell script for Windows sync
- **`sync-to-github.bat`** - Batch script for Windows sync
- **`sync-to-github.sh`** - Shell script for Linux/Mac sync
- **`.github/workflows/sync.yml`** - GitHub Actions for validation

### Documentation
- **`AI-Insights-Workflow-README.md`** - Complete setup and configuration guide
- **`Claude.md`** - Comprehensive n8n workflow building instructions

### n8n Skills & Expertise
- **`skills/`** - Specialized n8n workflow patterns and best practices
- **`n8n-skills/`** - Advanced n8n automation skills and documentation
- **`plans/`** - Workflow planning and architecture documents

## 🎯 Features

- **🤖 AI-Powered Research** - Uses OpenRouter with ChatGPT-4 for comprehensive research
- **📧 Automated Email Delivery** - Professional newsletters via Gmail integration
- **⏰ Scheduled Execution** - Runs automatically every morning at 7 AM
- **� Real-time Sync** - Automatic GitHub synchronization for version control
- **✅ Automated Validation** - GitHub Actions validate workflows on every push
- **�🔒 Secure Credentials** - Uses n8n's credential system for API key management
- **📚 Extensive Documentation** - Complete setup guides and troubleshooting

## 🚀 Quick Start

### Prerequisites
- n8n instance (self-hosted or cloud)
- OpenRouter API account
- Gmail account for email delivery

### Setup Steps

1. **Clone this repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/ai-automation-daily-insights.git
   cd ai-automation-daily-insights
   ```

2. **Import the workflow**
   - Go to your n8n instance
   - Import `daily-ai-insights-workflow.json` for testing
   - Or `daily-ai-insights-workflow-scheduled.json` for production

3. **Configure credentials**
   - Set up OpenRouter API credentials in n8n
   - Configure Gmail OAuth for email sending

4. **Test and deploy**
   - Test with manual trigger first
   - Switch to scheduled version for daily automation

See `AI-Insights-Workflow-README.md` for detailed setup instructions.

## 🔄 Sync & Automation

### Manual Sync
Keep your repository up-to-date with local changes:
```bash
# Windows PowerShell (recommended)
.\sync-to-github.ps1

# Windows Batch
sync-to-github.bat

# Linux/Mac
./sync-to-github.sh
```

### Automatic Sync
- **Git Hooks**: Automatic push on every commit
- **GitHub Actions**: Validates JSON syntax and repository structure on every push
- **Status Badge**: Shows validation status in README

### What Gets Synced
- Workflow JSON files
- Documentation updates
- Configuration changes
- Script improvements

## 🏗️ Architecture

```
Schedule Trigger (7 AM Daily)
    ↓
OpenRouter API (ChatGPT-4 Research)
    ↓
Gmail Send (Newsletter Delivery)
```

**Production Flow:**
```
Schedule Trigger → Research API → Newsletter API → Gmail Send
```

## � Monitoring & Validation

### GitHub Actions
The repository includes automated validation:
- ✅ JSON syntax validation for workflow files
- ✅ Sensitive file detection (prevents credential commits)
- ✅ Repository structure verification
- ✅ Automated status reporting

### Workflow Monitoring
- Check n8n dashboard for execution history
- Monitor email delivery success
- Review API usage and costs
- Track subscriber engagement

### Sync Status
- GitHub Actions badge shows validation status
- Commit history shows sync activity
- Automated notifications on sync completion

## 🔧 Customization

### Research Focus
Modify the research prompt to focus on:
- Specific AI technologies
- Industry sectors
- Geographic regions
- Time periods

### Newsletter Format
Customize the email styling:
- HTML templates
- Branding elements
- Content structure
- Delivery frequency

### Schedule
Adjust timing:
- Different hours/days
- Multiple deliveries
- Timezone settings

## 📁 Repository Structure

```
├── daily-ai-insights-workflow.json          # Manual testing version
├── daily-ai-insights-workflow-scheduled.json # Production scheduled version
├── AI-Insights-Workflow-README.md           # Detailed setup guide
├── Claude.md                                # n8n workflow instructions
├── mcp.json                                 # MCP server configuration
├── skills/                                  # n8n workflow skills
│   ├── n8n-code-javascript/
│   ├── n8n-code-python/
│   ├── n8n-expression-syntax/
│   ├── n8n-mcp-tools-expert/
│   ├── n8n-node-configuration/
│   ├── n8n-validation-expert/
│   └── n8n-workflow-patterns/
├── n8n-skills/                             # Advanced n8n skills
├── plans/                                   # Workflow planning docs
└── .claude/ & .vscode/                      # Development settings
```

## 🛠️ Technologies Used

- **n8n** - Workflow automation platform
- **OpenRouter** - AI model API aggregation
- **ChatGPT-4** - Research and analysis
- **Gmail API** - Email delivery
- **Git** - Version control

## 🔒 Security & Privacy

- API keys stored securely in n8n credentials
- No sensitive data committed to repository
- OAuth authentication for Gmail
- Research data handled securely

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📝 License

This project is open source. Please check individual files for specific licensing.

## 📞 Support

- **Issues**: Open a GitHub issue for bugs or feature requests
- **Documentation**: Check `AI-Insights-Workflow-README.md` for setup help
- **n8n Community**: Join the n8n community for workflow help

## 🙏 Acknowledgments

- Built with [n8n](https://n8n.io/) - The most popular workflow automation tool
- Powered by [OpenRouter](https://openrouter.ai/) - Universal AI API
- Inspired by the growing field of AI automation

---

**Ready to get daily AI insights?** Import the workflow and start automating your research today! 🚀