# FlowSnippet - Free Salesforce Flow Templates

**10 production-ready Salesforce Flow templates, free forever.**

Deploy these templates to your Salesforce org in seconds and save hours of development time.

---

## 🚀 One-Click Deploy

Deploy all 10 templates to your Salesforce org instantly:

[![Deploy to Salesforce](https://deploy-to-sfdx.com/dist/assets/images/DeployToSFDX.svg)](https://deploy-to-sfdx.com/)

*Requires Salesforce CLI installed. Learn more at [Salesforce CLI Setup](https://developer.salesforce.com/tools/sfdxcli)*

---

## 📚 Templates Included

###  **1. Lead Round Robin Assignment**
**Difficulty:** Beginner | **Category:** Sales
- Automatically distribute leads evenly across your sales team
- Configurable assignment rules
- Skip inactive users
- **Use Case:** Sales teams needing fair lead distribution

### **2. Opportunity Stage Auto-Update**
**Difficulty:** Beginner | **Category:** Sales
- Automatically progress opportunity stages based on activities
- Trigger stage changes when key milestones are reached
- **Use Case:** Ensure consistent opportunity management

### **3. Auto-Create Follow-Up Tasks**
**Difficulty:** Beginner | **Category:** Sales
- Automatically create follow-up tasks after meetings
- Set due dates based on meeting type
- **Use Case:** Never miss a follow-up with prospects

### **4. Email Alert Sequence**
**Difficulty:** Intermediate | **Category:** Marketing
- Send timed email sequences based on triggers
- Customizable delays between emails
- **Use Case:** Automated nurture campaigns

### **5. High Priority Case Alert**
**Difficulty:** Beginner | **Category:** Service
- Immediately alert managers of high-priority cases
- Escalate cases based on SLA criteria
- **Use Case:** Ensure critical issues get immediate attention

### **6. Duplicate Lead Checker**
**Difficulty:** Intermediate | **Category:** Data Quality
- Prevent duplicate leads from being created
- Check against email, phone, and company
- **Use Case:** Maintain clean lead database

### **7. Large Deal Approval Process**
**Difficulty:** Intermediate | **Category:** Sales
- Route large opportunities for approval
- Multi-level approval based on deal size
- **Use Case:** Governance for high-value deals

### **8. SLA Violation Notification**
**Difficulty:** Beginner | **Category:** Service
- Alert teams when SLA is at risk of violation
- Automatic escalation paths
- **Use Case:** Meet service level commitments

### **9. Territory Assignment**
**Difficulty:** Intermediate | **Category:** Sales
- Automatically assign accounts to territories
- Based on geography, industry, or size
- **Use Case:** Optimize territory management

### **10. Account Health Score Calculator**
**Difficulty:** Advanced | **Category:** Sales
- Calculate account health based on multiple factors
- Trigger alerts for at-risk accounts
- **Use Case:** Proactive account management

---

## 📦 Manual Installation

If you prefer manual installation:

### Option 1: Salesforce CLI
```bash
# Clone this repository
git clone https://github.com/fauzirentah/flowsnippet-free-templates.git
cd flowsnippet-free-templates

# Deploy to your org
sfdx force:source:deploy -p flows -u your-org-alias

# Activate the Flows
# Go to Setup → Flows → Activate each Flow
```

### Option 2: Download & Upload
1. Download the Flow XML files from the [flows/](flows/) directory
2. In Salesforce Setup, go to **Flows**
3. Click **New Flow** → **Import**
4. Upload the XML file
5. Activate the Flow

---

## 🎓 Getting Started

After deployment:

1. **Go to Setup** → Flows
2. **Find the imported Flows** (they'll be inactive)
3. **Review the Flow** to understand what it does
4. **Configure any settings** specific to your org
5. **Activate the Flow**
6. **Test thoroughly** in a sandbox first!

---

## 🔗 Learn More

### 📖 Documentation
- [Flow Builder Basics](https://help.salesforce.com/s/articleView?id=sf.flow_builder_overview.htm)
- [Flow Best Practices](https://help.salesforce.com/s/articleView?id=sf.flow_prep_bestpractices.htm)
- [FlowSnippet Guides](https://flowsnippet.com/docs)

### 💎 Want More Templates?
Visit **[FlowSnippet.com](https://flowsnippet.com)** for:
- **40+ Premium Templates** (Pro tier)
- Advanced automation workflows
- Industry-specific templates
- Video tutorials
- Priority support

---

## 📄 License

These free templates are provided under an unrestricted license:

✅ Use in unlimited Salesforce orgs
✅ Modify and customize as needed
✅ Use in commercial projects
✅ Share within your organization

**Attribution appreciated but not required.**

For full terms, see [FlowSnippet Terms of Service](https://flowsnippet.com/terms).

---

## 🤝 Support

### Free Template Support
- [Documentation](https://flowsnippet.com/docs)
- [Community Forum](https://flowsnippet.com/community) *(coming soon)*
- [GitHub Issues](https://github.com/fauzirentah/flowsnippet-free-templates/issues)

### Premium Support
Upgrade to [FlowSnippet Pro](https://flowsnippet.com) for:
- Priority email support
- Custom template requests
- Implementation guidance
- 40+ additional templates

---

## ⭐ Show Your Support

If these templates helped you, consider:
- Starring this repository
- Sharing with your Salesforce community
- Upgrading to [FlowSnippet Pro](https://flowsnippet.com)
- Following us on [LinkedIn](https://linkedin.com/company/flowsnippet)

---

**Built with ❤️ for the Salesforce community**

© 2025 FlowSnippet. All templates provided as-is with no warranties.

[FlowSnippet.com](https://flowsnippet.com) | [Docs](https://flowsnippet.com/docs) | [Terms](https://flowsnippet.com/terms) | [Privacy](https://flowsnippet.com/privacy)
