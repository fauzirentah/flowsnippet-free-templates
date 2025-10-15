#!/bin/bash

echo "Deleting old branches..."

# Delete old local and remote branches
old_branches=(
  "lead-round-robin"
  "opportunity-stage-update"
  "territory-assignment"
  "large-deal-approval"
  "auto-follow-up-tasks"
  "sla-violation-alert"
  "email-alert-sequence"
  "duplicate-lead-checker"
  "account-health-score"
  "high-priority-case-alert"
)

for branch in "${old_branches[@]}"; do
  branch_name="template/$branch"
  echo "Deleting template/$branch..."
  git branch -D "$branch_name" 2>/dev/null || true
  git push origin --delete "$branch_name" 2>/dev/null || true
done

echo ""
echo "Creating new branches with correct names..."

# Template configurations matching actual Firestore IDs
templates=(
  "AccountHealthScoreCalculator|AccountHealthScoreCalculator.flow-meta.xml"
  "AutoCreateFollowUpTasks|AutoCreateFollowUpTasks.flow-meta.xml"
  "CaseEscalationWithSLA|CaseEscalationWithSLA.flow-meta.xml"
  "DuplicatePrevention|DuplicatePrevention.flow-meta.xml"
  "EmailAlertSequence|EmailAlertSequence.flow-meta.xml"
  "LeadRoundRobinAssignment|LeadRoundRobinAssignment.flow-meta.xml"
  "OpportunityStageAutoUpdate|OpportunityStageAutoUpdate.flow-meta.xml"
  "RecordUpdateApprovalProcess|RecordUpdateApprovalProcess.flow-meta.xml"
  "SLAViolationNotification|SLAViolationNotification.flow-meta.xml"
  "TerritoryAssignment|TerritoryAssignment.flow-meta.xml"
)

for template in "${templates[@]}"; do
  IFS='|' read -r template_id filename <<< "$template"

  # Convert PascalCase to kebab-case
  kebab_case=$(echo "$template_id" | sed 's/\([A-Z]\)/-\1/g' | sed 's/^-//' | tr '[:upper:]' '[:lower:]')
  branch_name="template/$kebab_case"

  echo ""
  echo "=========================================="
  echo "Creating branch: $branch_name"
  echo "Template ID: $template_id"
  echo "Template file: $filename"
  echo "=========================================="

  # Create and switch to new branch from master
  git checkout -b "$branch_name" master

  # Remove all flow files except the current one
  find flows/main/default/flows/ -name "*.flow-meta.xml" ! -name "$filename" -delete

  # Update package.xml to include only this template
  cat > flows/main/default/package.xml << EOF
<?xml version="1.0" encoding="UTF-8"?>
<Package xmlns="http://soap.sforce.com/2006/04/metadata">
    <types>
        <members>${filename%.flow-meta.xml}</members>
        <name>Flow</name>
    </types>
    <version>60.0</version>
</Package>
EOF

  # Stage changes
  git add -A

  # Commit
  git commit -m "Create individual branch for $template_id template"

  # Push to GitHub
  git push -u origin "$branch_name"

  echo "✅ Branch $branch_name created and pushed"
done

# Return to master branch
git checkout master

echo ""
echo "=========================================="
echo "✅ All 10 template branches recreated!"
echo "=========================================="
echo ""
echo "Branches created:"
for template in "${templates[@]}"; do
  IFS='|' read -r template_id filename <<< "$template"
  kebab_case=$(echo "$template_id" | sed 's/\([A-Z]\)/-\1/g' | sed 's/^-//' | tr '[:upper:]' '[:lower:]')
  echo "  - template/$kebab_case (for template ID: $template_id)"
done
