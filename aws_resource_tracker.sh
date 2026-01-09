#!/bin/bash

##################################

# Author : Md Omer Farooq
# version : V1
# Date : 09-01-2026

# This script will List User owned AWS resources 

# It specifically lists below :
# --> S3 buckets 
# --> lambda functions
# --> Iam users
# --> Ec2 instances ( instance ID's)


# Note : To use this Script, you must have the AWS CLI installed and configured. See https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-getting-started.html for more information.

####################################

echo " Retrieving the List "

# List S3 buckets

echo "List of all user owned buckets : "

aws s3 ls

# List Lambda Functions

echo "list of Lambda functions : "

aws lambda list-functions | jq '[.Functions[].FunctionName]'

# List Iam Users 

echo "List of IAM Users : "

aws iam list-users

echo "List of Instance id's of Ec2 instances : " 

aws ec2 describe-instances \
    --query 'Reservations[*].Instances[*].{Instance:InstanceId,Subnet:SubnetId}' \
    --output json


echo " End of Script "

