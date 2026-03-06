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

```mermaid
graph TB
    User((Web User)) -->|HTTP:80| IGW

    subgraph "AWS VPC (eu-central-1)"
        IGW[Internet Gateway] -->|Ingress| ELB[AWS Elastic Load Balancer]
        
        subgraph "AZ: eu-central-1a"
            subgraph "Public Subnet A"
                NAT1[NAT Gateway 1]
            end
            subgraph "Private Subnet A"
                Node1[Worker Node 1<br/>t3.medium] -->|Outbound| NAT1
            end
        end

        subgraph "AZ: eu-central-1b"
            subgraph "Public Subnet B"
                NAT2[NAT Gateway 2]
            end
            subgraph "Private Subnet B"
                Node2[Worker Node 2<br/>t3.medium] -->|Outbound| NAT2
                Node3[Worker Node 3<br/>t3.medium] -->|Outbound| NAT2
            end
        end

        NAT1 -.->|Egress| IGW
        NAT2 -.->|Egress| IGW

        ELB ==>|Distributes Traffic| K8S_Cluster

        subgraph K8S_Cluster [EKS Cluster Managed Workloads]
            Pod1(Nginx Pod 1)
            Pod2(Nginx Pod 2)
            
            HPA{HPA} -.->|Auto-scales| Pod1
            HPA -.->|Auto-scales| Pod2
            
            CM[ConfigMap: Dashboard] -->|Mount| Pod1
            CM -->|Mount| Pod2
        end

        Node1 --- K8S_Cluster
        Node2 --- K8S_Cluster
        Node3 --- K8S_Cluster
    end
```

## 🛠️ Tech Stack

* **Infrastructure as Code (IaC):** Terraform
* **Cloud Provider:** Amazon Web Services (AWS)
* **Orchestration:** Kubernetes (EKS)
* **Application:** Nginx-based Showcase Dashboard with custom HTML/CSS injected via Kubernetes ConfigMaps.

## 🌐 Live Demo

You can explore the live showcase dashboard at the following link:
👉 **[Live EKS Showcase Dashboard](http://a7c82877566784f05838cb9f705eb2ae-1722743297.eu-central-1.elb.amazonaws.com/)**

> **⚠️ Note:** This environment is part of a scheduled architectural showcase. The infrastructure is set to be decommissioned on **March 10th, 2026**. After this date, please refer to the snapshots in the section below for visual proof of the deployment.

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

## 👨‍💻 About Me

I designed and implemented this project to showcase my passion for building scalable, secure, and automated cloud environments. As a Cloud Engineer, I focus on bridging the gap between infrastructure theory and hands-on, production-ready architectures.

**My Certifications:**
* **AWS Certified Solutions Architect – Associate**
* **AWS Certified AI Practitioner**
* **AWS Certified Cloud Practitioner**

---
*Note: This infrastructure is managed via Terraform for full lifecycle control.*