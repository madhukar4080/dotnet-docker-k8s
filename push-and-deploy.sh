#!/bin/bash
# Set variables
ACR_NAME="myacrname"
IMAGE_NAME="myapp"
NAMESPACE="my-namespace"

# Login to Azure
az acr login --name $ACR_NAME

# Build Docker image
docker build -t $IMAGE_NAME:latest .

# Tag for ACR
docker tag $IMAGE_NAME:latest $ACR_NAME.azurecr.io/$IMAGE_NAME:latest

# Push to ACR
docker push $ACR_NAME.azurecr.io/$IMAGE_NAME:latest

# Apply Kubernetes manifests
kubectl apply -f k8s/ --namespace $NAMESPACE
