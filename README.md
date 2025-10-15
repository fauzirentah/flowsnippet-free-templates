# FlowSnippet - Free Salesforce Flow Templates

> 10 production-ready Salesforce Flow templates - **Free Forever**

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/deploy.png)](https://githubsfdeploy.herokuapp.com/app/githubdeploy/YOUR-GITHUB-USERNAME/flowsnippet-free-templates)

## 🚀 Quick Deploy

Click the "Deploy to Salesforce" button above to install all 10 templates in one click!

**What happens when you click:**
1. You'll be redirected to login to your Salesforce org
2. The deployment tool will automatically install all Flow templates
3. You'll see a success confirmation
4. Templates will be available in Setup → Flows

**No installation required!** Works directly from your browser.

---

## 📦 What's Included

This repository contains 10 production-ready Salesforce Flow templates that you can deploy instantly:

### Sales Automation (4 templates)
1. **Lead Round Robin Assignment** - Automatically distribute leads to active sales reps
2. **Opportunity Stage Auto-Update** - Update opportunity stages based on activities
3. **Territory Assignment** - Assign leads based on geographic territory rules
4. **Large Deal Approval Process** - Route high-value deals for manager approval

### Service Automation (2 templates)
5. **Auto-Create Follow-Up Tasks** - Generate follow-up tasks at key milestones
6. **SLA Violation Notification** - Alert teams when SLA thresholds are breached

### Marketing Automation (1 template)
7. **Email Alert Sequence** - Automated email nurture campaigns

### Data Quality (2 templates)
8. **Duplicate Lead Checker** - Detect and prevent duplicate lead creation
9. **Account Health Score Calculator** - Calculate account health scores automatically

### Admin Tools (1 template)
10. **High Priority Case Alert** - Immediate notifications for urgent cases

---

## 💻 Alternative: Manual Installation

If you prefer to install manually or need to customize before deployment:

### Prerequisites
- Salesforce CLI installed ([Download](https://developer.salesforce.com/tools/sfdxcli))
- Access to a Salesforce org (Sandbox or Production)

### Installation Steps

```bash
# Clone this repository
git clone https://github.com/YOUR-GITHUB-USERNAME/flowsnippet-free-templates.git
cd flowsnippet-free-templates

# Authenticate with your Salesforce org
sf org login web --alias my-org

# Deploy all templates
sf project deploy start --source-dir flows --target-org my-org

# Or deploy a specific template
sf project deploy start --source-dir flows/main/default/flows/LeadRoundRobinAssignment.flow-meta.xml --target-org my-org
```

---

## 📖 Template Documentation

Each template includes:
- ✅ Complete technical documentation
- ✅ Configuration instructions
- ✅ Testing scenarios
- ✅ Customization examples
- ✅ Troubleshooting guide

**View full documentation:** [FlowSnippet.com/docs](https://flowsnippet.com/templates)

---

## ⚙️ Post-Installation

After deployment:

1. **Activate Templates**: Go to Setup → Flows → Select each Flow → Activate
2. **Configure Settings**: Customize email addresses, thresholds, or business logic
3. **Test**: Create test records to verify Flow execution
4. **Monitor**: Check Debug Logs to ensure Flows are running correctly

---

## 🎯 Template Details

### 1. Lead Round Robin Assignment
**Type:** Record-Triggered Flow
**Object:** Lead
**Trigger:** When a Lead is created
**Purpose:** Distributes new leads evenly among active sales reps

**Key Features:**
- Checks for active sales users
- Round-robin distribution logic
- Error handling with email notifications
- Works with standard Lead object

---

### 2. Opportunity Stage Auto-Update
**Type:** Record-Triggered Flow
**Object:** Opportunity
**Trigger:** When Opportunity is updated
**Purpose:** Automatically advances opportunity stages based on activities

**Key Features:**
- Updates stages based on contact roles
- Checks for products added
- Validates required fields
- Prevents stage skipping

---

### 3. Auto-Create Follow-Up Tasks
**Type:** Record-Triggered Flow
**Object:** Opportunity
**Trigger:** When stage changes
**Purpose:** Creates follow-up tasks at key opportunity stages

**Key Features:**
- Stage-specific task creation
- Configurable due dates
- Assigns to opportunity owner
- Includes helpful task descriptions

---

### 4. Email Alert Sequence
**Type:** Schedule-Triggered Flow
**Trigger:** Daily at specified time
**Purpose:** Sends automated email nurture sequence

**Key Features:**
- Day 0, Day 3, Day 7 email cadence
- Customizable email templates
- Tracks email sent dates
- Prevents duplicate sends

---

### 5. High Priority Case Alert
**Type:** Record-Triggered Flow
**Object:** Case
**Trigger:** When Priority is set to High
**Purpose:** Immediate notifications for urgent cases

**Key Features:**
- Instant email alerts
- Sends to case owner and manager
- Includes case details
- Escalation logic

---

### 6. Duplicate Lead Checker
**Type:** Record-Triggered Flow (Before Save)
**Object:** Lead
**Trigger:** Before a Lead is created
**Purpose:** Detects and prevents duplicate lead creation

**Key Features:**
- Email-based duplicate detection
- Adds warning to Description field
- Runs before record save
- Zero performance impact

---

### 7. Large Deal Approval Process
**Type:** Record-Triggered Flow
**Object:** Opportunity
**Trigger:** When Amount exceeds threshold
**Purpose:** Routes high-value deals for management approval

**Key Features:**
- Configurable amount threshold ($100k default)
- Automatic manager lookup
- Creates approval record
- Email notifications

---

### 8. SLA Violation Notification
**Type:** Record-Triggered Flow
**Object:** Case
**Trigger:** When SLA fields update
**Purpose:** Escalating alerts at SLA milestones

**Key Features:**
- 75%, 90%, 100% SLA alerts
- Multiple notification levels
- Tracks alert history
- Prevents duplicate alerts

---

### 9. Territory Assignment
**Type:** Record-Triggered Flow
**Object:** Lead
**Trigger:** When a Lead is created
**Purpose:** Assigns leads to reps based on territory

**Key Features:**
- Geographic territory rules (US regions, APAC, UK)
- State/country-based assignment
- Fallback logic for unknown territories
- Queue assignment for unassigned regions

---

### 10. Account Health Score Calculator
**Type:** Record-Triggered Flow
**Object:** Account
**Trigger:** When Account is updated
**Purpose:** Calculates account health scores

**Key Features:**
- Based on opportunities and cases
- Automatic score updates
- Alerts for at-risk accounts
- Configurable scoring logic

---

## 🛠️ Customization

All templates are fully customizable:

1. **Edit in Flow Builder**: Setup → Flows → Edit
2. **Modify Logic**: Adjust decision criteria, formulas, or actions
3. **Change Recipients**: Update email addresses or notification recipients
4. **Adjust Thresholds**: Modify amount thresholds, time delays, or conditions
5. **Add Fields**: Include additional fields in updates or emails

**No code required!** Use Salesforce's point-and-click Flow Builder.

---

## 🧪 Testing

Recommended testing approach:

1. **Deploy to Sandbox First**: Test in a non-production environment
2. **Create Test Records**: Verify each Flow triggers correctly
3. **Check Debug Logs**: Setup → Debug Logs → Monitor Flow execution
4. **Validate Results**: Confirm expected outcomes (emails sent, records updated, etc.)
5. **Production Deployment**: Deploy to production once validated

---

## 🔒 Security & Permissions

All templates run in **system context** with full access to:
- Standard Salesforce objects (Lead, Opportunity, Case, Account, Task)
- Standard fields only (no custom fields required)
- Email notifications via Salesforce email services

**No additional permissions or licenses required!**

---

## 📊 Requirements

- **Salesforce Edition**: Any edition (Professional, Enterprise, Unlimited, Developer)
- **User Permissions**: System Administrator or Customize Application
- **API Version**: Salesforce API v60.0+
- **Objects**: Standard objects only (Lead, Opportunity, Case, Account, Task)

---

## 🆘 Support

Need help?

- **Documentation**: [FlowSnippet.com/docs](https://flowsnippet.com/templates)
- **Video Tutorials**: Coming soon!
- **Community**: [GitHub Discussions](https://github.com/YOUR-GITHUB-USERNAME/flowsnippet-free-templates/discussions)
- **Issues**: [Report a Bug](https://github.com/YOUR-GITHUB-USERNAME/flowsnippet-free-templates/issues)

---

## 🎁 Want More?

These 10 templates are **free forever**, but we have 40+ additional premium templates available:

- Advanced automation workflows
- Multi-object orchestration
- Integration templates
- Industry-specific flows
- Custom object support

**Check out FlowSnippet Pro:** [FlowSnippet.com/pricing](https://flowsnippet.com/pricing)

---

## 📝 License

These templates are provided free of charge for use in any Salesforce org (commercial or personal).

**Attribution appreciated but not required!**

---

## 🌟 Show Your Support

If you find these templates helpful:
- ⭐ Star this repository
- 🔄 Share with your Salesforce network
- 💬 Leave feedback on [FlowSnippet.com](https://flowsnippet.com)
- 🐦 Tweet about it (tag @FlowSnippet)

---

## 🚀 About FlowSnippet

FlowSnippet provides production-ready Salesforce Flow templates that save administrators hours of development time.

**Website:** [FlowSnippet.com](https://flowsnippet.com)
**Twitter:** [@FlowSnippet](https://twitter.com/flowsnippet)
**LinkedIn:** [FlowSnippet](https://linkedin.com/company/flowsnippet)

---

Built with ❤️ for the Salesforce community
