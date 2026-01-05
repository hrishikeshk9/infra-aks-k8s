# Variables
RG_NAME="poc-aks-rg"
LOCATION="eastus"
CLUSTER_NAME="poc-aks-cluster"

# 1. Create a Resource Group
az group create --name $RG_NAME --location $LOCATION

az aks update \
    --resource-group $RG_NAME \
    --name $CLUSTER_NAME \
#    --node-count 1 \
#    --node-vm-size Standard_B2s \
#    --tier free \
#    --os-sku AzureLinux \
#    --enable-managed-identity \
#    --generate-ssh-keys

# 2. Create a small 1-node AKS cluster
# Uses 'Free' tier and cost-effective B-series VM
az aks create \
    --resource-group $RG_NAME \
    --name $CLUSTER_NAME \
    --node-count 1 \
    --node-vm-size Standard_B2s \
    --tier free \
    --os-sku AzureLinux \
    --enable-managed-identity \
    --generate-ssh-keys


# 3. Get credentials to access with kubectl
az aks get-credentials --resource-group $RG_NAME --name $CLUSTER_NAME
