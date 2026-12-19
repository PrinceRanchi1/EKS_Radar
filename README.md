# project

# Check SecretProviderClass
kubectl get secretproviderclass -n project-1

# Check backend pods
kubectl get pods -n project-1

# Check Kubernetes Secret
kubectl get secret backend-env -n project-1

# Check mounted files
kubectl exec -it -n project-1 deploy/backend -- \
  ls /mnt/secrets-store


kubectl exec -it -n project-1 deploy/backend -- \
  printenv | cut -d= -f1 | sort