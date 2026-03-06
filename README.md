# AWS EKS Infrastructure & Showcase Dashboard 🚀

A production-ready Kubernetes infrastructure provisioned on AWS using Terraform. This project demonstrates high availability, automated scaling, and secure networking for modern cloud-native applications.

## 🏗️ Architecture Overview

The infrastructure is built following the **AWS Well-Architected Framework**, ensuring a robust foundation for containerized workloads:

* **Networking (VPC):** Custom VPC with a Multi-AZ layout:
    * **Public Subnets:** Specifically tagged for Elastic Load Balancer (ELB) placement.
    * **Private Subnets:** Isolated subnets for Worker Nodes to ensure zero direct internet exposure.
    * **NAT Gateways:** Redundant gateways providing secure outbound connectivity for private resources.
* **Orchestration (Amazon EKS):** Managed Kubernetes cluster running version **1.31**.
* **Security & Encryption:**
    * **AWS KMS:** Full encryption for Kubernetes secrets and EBS volumes.
    * **Security Groups:** Fine-grained traffic control between the Control Plane and Worker Nodes.
    * **IAM Roles:** Following the principle of least privilege for node and cluster execution.
* **Compute:** Managed Node Group consisting of **3 x t3.medium** instances, optimized for reliability and cost-efficiency.
* **Scaling:** Integrated **Horizontal Pod Autoscaler (HPA)** that monitors CPU utilization to dynamically scale replicas based on real-time demand.

## 🛠️ Tech Stack

* **Infrastructure as Code (IaC):** Terraform
* **Cloud Provider:** Amazon Web Services (AWS)
* **Orchestration:** Kubernetes (EKS)
* **Application:** Nginx-based Showcase Dashboard with custom HTML/CSS injected via Kubernetes ConfigMaps.

### Architecture Diagram

```mermaid
graph TD
    User((Web User)) -->|HTTP:80| ELB[AWS Elastic Load Balancer]
    
    subgraph "AWS VPC (eu-central-1)"
        ELB
        
        subgraph "Private Subnets (EKS Managed Nodes)"
            Node1[Worker Node 1<br/>t3.medium]
            Node2[Worker Node 2<br/>t3.medium]
            Node3[Worker Node 3<br/>t3.medium]
        end
        
        ELB -->|Load Balances| Node1
        ELB -->|Load Balances| Node2
        ELB -->|Load Balances| Node3
        
        subgraph "Kubernetes Workloads"
            Node1 --> Pod1(Nginx Pod)
            Node2 --> Pod2(Nginx Pod)
            Node3 --> Pod3(Nginx Pod)
            
            HPA{Horizontal Pod<br/>Autoscaler} -.->|Monitors CPU| Pod1
            HPA -.->|Monitors CPU| Pod2
            HPA -.->|Monitors CPU| Pod3
            
            CM[ConfigMap<br/>Dashboard HTML] -.->|Volume Mount| Pod1
            CM -.->|Volume Mount| Pod2
            CM -.->|Volume Mount| Pod3
        end
    end
```

## 🚀 Deployment Guide

### 1. Provision Infrastructure (Terraform)
Initialize the environment and apply the configuration:
```bash
terraform init
terraform plan
terraform apply -auto-approve
```

### 2. Configure Cluster Access
Update your local kubeconfig to connect to the new EKS cluster:
```bash
aws eks update-kubeconfig --region eu-central-1 --name thanos-eks-cluster
```

### 3. Deploy the Application (Kubernetes)
Apply the manifests located in the `k8s-manifests/` directory:
```bash
kubectl apply -f k8s-manifests/
```

### 4. Access the Dashboard
Retrieve the external DNS of the Load Balancer:
```bash
kubectl get svc -n showcase
```

## 📸 Project Snapshots

### The Custom Dashboard
![EKS Dashboard](images/eks-dashboard.png)

### Live Cluster Status
![Terminal Proof](images/terminal-proof.png)

## 👨‍💻 About the Author

This project was designed and implemented by **Athanasios Kelempekas**, a Cloud & Platform Engineer focused on building scalable, secure, and automated cloud architectures.

**Certifications:**
* **AWS Certified Solutions Architect – Associate**
* **AWS Certified AI Practitioner**
* **AWS Certified Cloud Practitioner**

---
*Note: This infrastructure is managed via Terraform for full lifecycle control.*