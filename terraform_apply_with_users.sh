#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "==> terraform init"
terraform init -input=false

echo "==> Importing existing IAM users back into state..."
# Left side: TF resource address in your .tf files
# Right side: the AWS IAM username that already exists in your account
terraform import aws_iam_user.developer developer || true
terraform import aws_iam_user.manager   manager   || true

# OPTIONAL: If you also kept policies/attachments and want TF to manage them again, import them too:
# terraform import aws_iam_user_policy_attachment.developer_eks developer/AmazonEKSDeveloperPolicy || true
# terraform import aws_iam_policy.developer_eks  arn:aws:iam::<ACCOUNT_ID>:policy/AmazonEKSDeveloperPolicy || true
# terraform import aws_iam_policy.eks_assume_admin arn:aws:iam::<ACCOUNT_ID>:policy/AmazonEKSAssumeAdminPolicy || true
# terraform import aws_iam_role.eks_admin eks-admin-role-name || true

echo "==> terraform apply"
terraform apply -auto-approve
echo "✅ Apply complete."

