# Deleting the resource group removes the cluster and its underlying nodes
az group delete --name poc-aks-rg --yes --no-wait
