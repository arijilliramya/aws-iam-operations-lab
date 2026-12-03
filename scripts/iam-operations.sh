
#!/bin/bash
set -e

echo "===== AWS IAM OPERATIONS ====="

# 1. Create IAM Users
for user in user-1 user-2 user-3
do
    aws iam create-user --user-name "$user" || echo "$user may already exist"
done

# 2. Create IAM Groups
aws iam create-group --group-name S3-Support || true
aws iam create-group --group-name EC2-Support || true

# 3. Add users to groups
aws iam add-user-to-group \
--user-name user-1 --group-name S3-Support

aws iam add-user-to-group \
--user-name user-2 --group-name EC2-Support

# 4. Attach S3 ReadOnly permissions
aws iam attach-group-policy \
--group-name S3-Support \
--policy-arn arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess

# 5. Attach EC2 ReadOnly permissions
aws iam attach-group-policy \
--group-name EC2-Support \
--policy-arn arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess

# 6. Display users
echo "===== IAM USERS ====="
aws iam list-users --output table

# 7. Display groups
echo "===== IAM GROUPS ====="
aws iam list-groups --output table

# 8. Display group policies
echo "===== GROUP PERMISSIONS ====="
aws iam list-attached-group-policies \
--group-name S3-Support

aws iam list-attached-group-policies \
--group-name EC2-Support

echo "===== IAM OPERATIONS COMPLETED ====="
