What This Project Is & Real-Time Use Cases
What it does: Delivers a production-oriented, full-stack MERN Stack (MongoDB + Express/Node.js Backend + React Frontend) application from developer commit to live HTTPS/ALB-backed Kubernetes clusters across 6 environments (dev → qa → perf → uat → pre-prod → prod) using   Terraform, Jenkins, Amazon ECR, Helm, ArgoCD, and Prometheus/Grafana.

Key Upgrades for Remote Jobs & Consulting Contracts:

Zero Static SSH Keys: Replaces SSH bastion exposure with AWS Systems Manager (SSM) Session Manager for connecting to the Jenkins/SonarQube EC2 and VPC Jump Server.

Private EKS Architecture: Control plane and worker nodes sit in private subnets, accessed via a scoped Jump Server in the VPC.

CI-to-GitOps Separation ([skip ci]): Jenkins builds, scans (SonarQube, OWASP Dependency-Check, Trivy), pushes immutable tags to Amazon ECR (or Docker Hub for Method 1), and updates Helm values.yaml image tags—leaving ArgoCD to reconcile Kubernetes declaratively.

Alternative CI Portability: Includes a clean ci-alternatives/ reference note mapping Jenkins stages 1:1 to GitHub Actions (DevOpsified 1), GitLab CI, Azure Pipelines, and AWS CodePipeline.

Real-Time Use Cases:

End-to-end client engagements migrating full-stack MERN applications to private AWS EKS with AWS Load Balancer Controller (ALB) and Route 53.

Enterprise DevSecOps pipelines requiring SAST (SonarQube), SCA (OWASP Dependency-Check), and Container Scanning (Trivy) before pushing to private Amazon ECR.

Multi-environment Helm + ArgoCD GitOps delivery with built-in Prometheus & Grafana dashboards.


Developer Push (feature -> main) ──▶ GitHub (srinutechguru/cap09-devopsified-mern-eks-gitops)
                                              │
                                              ▼ (Webhook)
                    Jenkins CI/CD Server (EC2 via AWS SSM Session Manager)
  ┌───────────────────────────────────────────┼───────────────────────────────────────────┐
  │ 1. Terraform Infra Pipeline (VPC + Jump Server + Private EKS 1.31 + ECR + ALB + R53)  │
  │ 2. Backend CI  : Node 20 -> Test -> SonarQube -> OWASP DC -> Trivy -> Push ECR        │
  │ 3. Frontend CI : React   -> Test -> SonarQube -> OWASP DC -> Trivy -> Push ECR        │
  │ 4. GitOps Tag Bump: Update Helm values.yaml (image.tag) & git push with [skip ci]     │
  └───────────────────────────────────────────┴───────────────────────────────────────────┘
                                              │
                 ┌────────────────────────────┴────────────────────────────┐
                 ▼                                                         ▼
 Method 1: Local KinD (cka)                                Method 2: AWS Cloud (Private EKS 1.31)
   ├── Terraform (6 namespaces: cap09-dev..prod)             ├── VPC + Private Subnets + SSM Jump Server
   ├── Docker Compose / KinD MongoDB + API + React           ├── AWS Load Balancer Controller + ALB + Route 53
   └── ArgoCD ApplicationSet + Helm Chart                    └── ArgoCD + Helm (kube-prometheus-stack)



Complete Folder Structure:

cap09-devopsified-mern-eks-gitops/
├── terraform/
│   ├── method1-local-kind/
│   │   ├── versions.tf
│   │   ├── main.tf
│   │   └── outputs.tf
│   └── method2-aws-eks/
│       ├── versions.tf
│       ├── variables.tf
│       ├── vpc-and-jumpserver.tf
│       ├── eks-cluster.tf
│       ├── ecr.tf
│       ├── alb-irsa-route53.tf
│       └── outputs.tf
├── app/
│   ├── backend/
│   │   ├── package.json
│   │   ├── Dockerfile
│   │   ├── src/
│   │   │   ├── server.js
│   │   │   └── models/Task.js
│   │   └── tests/health.test.js
│   └── frontend/
│       ├── package.json
│       ├── Dockerfile
│       ├── nginx.conf
│       ├── public/index.html
│       └── src/App.jsx
├── helm/
│   └── mern-stack/
│       ├── Chart.yaml
│       ├── values.yaml
│       ├── values-dev.yaml
│       ├── values-prod.yaml
│       └── templates/
│           ├── mongodb.yaml
│           ├── backend.yaml
│           ├── frontend.yaml
│           ├── ingress-alb.yaml
│           └── hpa-pdb.yaml
├── argocd/
│   ├── app-project.yaml
│   └── applicationset.yaml
├── monitoring/
│   ├── prometheus-values.yaml
│   └── grafana-dashboards-notes.md
├── jenkins/
│   ├── Jenkinsfile.infra
│   ├── Jenkinsfile.backend
│   └── Jenkinsfile.frontend
├── scripts/
│   ├── autofix.sh
│   ├── build-and-load.sh
│   ├── promote.sh
│   └── validate.sh
├── docs/
│   ├── local_instructions_execution_validation.txt
│   ├── aws_terraform_ssm_eks_runbook.txt
│   ├── jenkins_sonarqube_owasp_ecr_runbook.txt
│   └── ci_alternatives_mapping.txt
├── sonar-project.properties
├── .env.example
├── .gitignore
└── README.md


# cap09-devopsified-mern-eks-gitops

End-to-end **DevOpsified 2 — MERN Stack (MongoDB, Express, React, Node.js)** platform featuring:
- **Terraform IaC:** Method 1 (Local KinD `cka` namespaces) & Method 2 (**AWS VPC + SSM Jump Server + Private EKS 1.31 + Amazon ECR + ALB Controller + Route 53**)
- **Jenkins DevSecOps Pipelines:** `Jenkinsfile.infra` (Terraform), `Jenkinsfile.backend`, and `Jenkinsfile.frontend` with **SonarQube**, **OWASP Dependency-Check**, **Trivy**, and `[skip ci]` GitOps tag updates
- **Helm + ArgoCD GitOps:** Declarative multi-environment reconciliation (`dev` → `prod`)
- **Observability:** **Prometheus & Grafana** via Helm (`kube-prometheus-stack`)



