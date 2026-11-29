# 1. Create Infrastructure
terraform init
terraform apply -auto-approve

# 2. Connect to EKS
aws eks update-kubeconfig --region eu-west-2 --name jhansi-eks-cluster

# 3. Check Nodes
kubectl get nodes

# 4. Deploy App
kubectl apply -f k8s/deployment.yaml
kubectl get svc jhansi-app-service

# 5. Install Prometheus + Grafana
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install prometheus prometheus-community/kube-prometheus-stack -f monitoring/prometheus-values.yaml

# 6. Get Grafana URL
kubectl get svc prometheus-grafana

# 7. Destroy - SAVE COST!
terraform destroy -auto-approve
