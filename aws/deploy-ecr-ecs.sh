#!/bin/bash
set -e
REGION="ap-south-1"
ACCOUNT_ID="399008175206"
ECR_URI="$ACCOUNT_ID.dkr.ecr.$amazonaws.com"

# 1. Provision VPC, Subnets, Security Groups, ECR & ECS Cluster via CloudFormation IaC
aws cloudformation deploy \
  --template-file aws/cloudformation-vpc-ecs.yaml \
  --stack-name fullstack-infra \
  --region $REGION

# 2. Authenticate Docker & Push Container Images to ECR
aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ECR_URI
docker build -t flask-backend ./backend
docker tag flask-backend:latest $ECR_URI/flask-backend:latest
docker push $ECR_URI/flask-backend:latest

docker build -t express-frontend ./frontend
docker tag express-frontend:latest $ECR_URI/express-frontend:latest
docker push $ECR_URI/express-frontend:latest

# 3. Register ECS Task Definition
aws ecs register-task-definition --cli-input-json file://aws/ecs-task-definition.json --region $REGION
