#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "==> terraform init"
terraform init -input=false

echo "==> Removing IAM users from state so destroy won't touch them..."
# If these are already removed, ignore the error.
terraform state rm aws_iam_user.developer || true
terraform state rm aws_iam_user.manager   || true

# OPTIONAL: If you also want to KEEP any IAM policies / attachments, remove them from state too:
# terraform state rm aws_iam_user_policy_attachment.developer_eks || true
# terraform state rm aws_iam_policy.eks_assume_admin              || true
# terraform state rm aws_iam_policy.developer_eks                 || true
# terraform state rm aws_iam_role.eks_admin                       || true

echo "==> Destroying everything still in state..."
terraform destroy -auto-approve
echo "✅ Destroy complete. The IAM users still exist in AWS."

