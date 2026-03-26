# Fuel Card Details Automation

**Converted from Power Automate Desktop to n8n Workflow**

This automated workflow processes fuel card information from an Excel file, retrieves detailed transaction data from the Qatar National Bank Alahli fuel portal, and exports comprehensive reports.

## 🚀 What It Does

The workflow automates the manual process of:
1. **Reading fuel card data** from `D:\Fuel Cards Information.xlsx`
2. **Searching each card** on the fuel portal website
3. **Setting date ranges** (last month to current date)
4. **Exporting detailed transactions** to individual Excel files
5. **Extracting online balances** and updating the master file
6. **Sending completion notifications** via email

## 📋 Prerequisites

### Required Files
- `D:\Fuel Cards Information.xlsx` - Master Excel file with fuel card data
- Excel file must have a column named `Card Name`

### n8n Setup
- n8n instance running (Docker or cloud)
- API access enabled
- Gmail credentials configured for notifications

### Credentials Needed
1. **Gmail OAuth2** - For sending completion notifications
2. **Fuel Portal Access** - May need authentication headers (see customization section)

## 🛠️ Installation & Setup

### 1. Import the Workflow
```bash
# Use VS Code task to import
Ctrl+Shift+P → "Tasks: Run Task" → "Import Fuel Card Workflow to n8n"
```

Or manually:
1. Open your n8n instance
2. Go to Workflows → Import
3. Upload `fuel-card-automation-workflow.json`

### 2. Configure Credentials
In n8n, set up:
- **Gmail OAuth2**: For email notifications
- **HTTP Request nodes**: May need authentication headers for the fuel portal

### 3. Test the Setup
```bash
# Use VS Code tasks to validate
Ctrl+Shift+P → "Tasks: Run Task" → "Validate Fuel Card Workflow"
Ctrl+Shift+P → "Tasks: Run Task" → "Test Fuel Card Excel File"
```

## 🔧 Workflow Architecture

```
Excel Reader → Initialize → Load Portal → Process Cards Loop
    ↓              ↓            ↓              ↓
Search API → Export API → Save Excel → Extract Balance
    ↓              ↓            ↓              ↓
Update Master → Completion → Send Notification
```

### Key Components

#### 1. Excel Reader (`n8n-nodes-base.spreadsheetFile`)
- Reads fuel card data from Excel file
- Supports headers and typed values

#### 2. HTTP Request Nodes
- **Load Fuel Portal**: Initial page load with proper headers
- **Search Card API**: Searches for specific card details
- **Export to Excel API**: Downloads detailed transaction reports

#### 3. Function Nodes
- **Process Cards Loop**: Iterates through each fuel card
- **Extract Online Balance**: Parses balance information from responses

#### 4. File Operations
- **Save Excel File**: Stores individual card reports
- **Update Master Excel**: Updates balances in master file

#### 5. Gmail Integration
- Sends completion summary with processing statistics

## ⚙️ Customization

### Date Range Configuration
Modify the date range in the HTTP Request nodes:
```javascript
// Current: Last month to today
"fromDate": "={{ $now.minus({months: 1}).format('YYYY-MM-DD') }}"
"toDate": "={{ $now.format('YYYY-MM-DD') }}"

// Custom range example:
"fromDate": "={{ $now.minus({days: 7}).format('YYYY-MM-DD') }}"
"toDate": "={{ $now.format('YYYY-MM-DD') }}"
```

### Authentication Headers
If the fuel portal requires authentication, add headers to HTTP Request nodes:
```json
{
  "name": "Authorization",
  "value": "Bearer YOUR_TOKEN_HERE"
}
```

### Balance Extraction
Customize the balance extraction logic in the Function node:
```javascript
// Adjust selectors based on actual HTML structure
const balanceElement = $('strong').first(); // or specific selector
const onlineBalance = balanceElement.text().trim();
```

### File Paths
Update file paths as needed:
```javascript
// Master Excel file
"D:\\Fuel Cards Information.xlsx"

// Export location
"D:\\Fuel Card Details_{{ $json.cardName }}_{{ $now.format('YYYY-MM-DD') }}.xlsx"
```

## 🎯 Usage

### Manual Execution
1. Open n8n workflow
2. Click "Execute Workflow"
3. Monitor execution in real-time

### Scheduled Execution
1. Add a Schedule Trigger node at the beginning
2. Set desired schedule (e.g., daily at 6 AM)
3. Activate the workflow

### API Trigger
1. Add a Webhook node
2. Configure endpoint URL
3. Call via HTTP POST to trigger execution

## 📊 Output Files

### Individual Card Reports
- **Location**: `D:\Fuel Card Details_[CardName]_[Date].xlsx`
- **Content**: Detailed transactions for each card
- **Format**: Excel spreadsheet with all transaction details

### Updated Master File
- **Location**: `D:\Fuel Cards Information.xlsx`
- **Updates**:
  - `Online Balance` column with current balances
  - `Last Updated` timestamp
  - `Export File` reference to individual reports

## 📧 Notifications

### Email Content
Subject: `Fuel Card Processing Complete - [Date]`

Body includes:
- Processing status
- Number of cards processed
- Timestamp
- Summary of exported files

## 🔍 Troubleshooting

### Common Issues

**Excel File Not Found**
```
❌ Excel file not found at D:\Fuel Cards Information.xlsx
```
- Verify file exists at specified path
- Check file permissions
- Ensure Excel is not open/locked

**API Authentication Failed**
```
HTTP 401 Unauthorized
```
- Check fuel portal authentication requirements
- Add required headers/tokens
- Verify credentials are valid

**JSON Validation Errors**
```
❌ Invalid JSON: Unexpected token
```
- Run validation task to check syntax
- Verify all brackets and commas are correct
- Check for special characters in strings

**Email Not Sending**
```
Gmail authentication failed
```
- Reconfigure Gmail OAuth2 credentials
- Check app passwords if using Gmail
- Verify recipient email addresses

### Debug Mode
1. Add debug logging to Function nodes:
```javascript
console.log('Processing card:', $json.cardName);
console.log('Response data:', response);
```

2. Test individual nodes before running full workflow

3. Check n8n execution logs for detailed error messages

## 📈 Performance

### Processing Time
- **Per Card**: ~30-60 seconds (depending on transaction volume)
- **Total Time**: ~5-15 minutes for 10-20 cards
- **Rate Limiting**: Built-in delays prevent portal overload

### Resource Usage
- **Memory**: ~50-100MB per execution
- **Storage**: ~1-5MB per card export file
- **Network**: Moderate API calls to fuel portal

## 🔒 Security

### Credentials
- Store API keys securely in n8n credentials
- Never commit sensitive data to version control
- Use environment-specific credential sets

### Data Protection
- Process sensitive card data securely
- Clean up temporary files after processing
- Implement proper access controls

## 🚀 Advanced Features

### Error Handling
- Automatic retry on failed API calls
- Graceful handling of missing data
- Comprehensive error logging

### Monitoring
- Execution tracking and reporting
- Performance metrics collection
- Automated alerting for failures

### Scalability
- Batch processing for large card lists
- Parallel processing capabilities
- Configurable concurrency limits

## 📚 API Reference

### Fuel Portal Endpoints
- **Base URL**: `https://fuelportal.qnbalahli.com/FuelCard/`
- **Search**: `POST /FuelCard/Search`
- **Export**: `GET /FuelCard/ExportToExcel`

### n8n Node Documentation
- [Spreadsheet File](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.spreadsheetfile/)
- [HTTP Request](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.httprequest/)
- [Function](https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.function/)
- [Gmail](https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.gmail/)

---

**Converted from Power Automate Desktop workflow to enterprise-grade n8n automation**