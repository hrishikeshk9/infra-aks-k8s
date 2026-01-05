# Register the AKS resource provider
az provider register --namespace Microsoft.ContainerService

# (Optional) Check the status - wait until it says 'Registered'
az provider show --namespace Microsoft.ContainerService --query registrationState
