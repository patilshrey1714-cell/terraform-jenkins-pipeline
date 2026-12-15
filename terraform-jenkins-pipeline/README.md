# Parameterized Terraform Jenkins Pipeline

This repository contains a declarative `Jenkinsfile` that lets users select Terraform actions (`init`, `plan`, `apply`, `destroy`) at runtime, enforces manual approval gates before `apply` and `destroy`, and securely injects Azure credentials via Jenkins Credentials.

## Repository Structure
```text
terraform-jenkins-pipeline/
├── Jenkinsfile
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── envs/
│       ├── dev.tfvars
│       └── uat.tfvars
└── README.md
```

## Jenkins Credentials Setup
1. **Manage Jenkins -> Credentials -> System -> Global credentials -> Add Credentials**
   - `azure-sp-credentials` (**Username with password**): Azure `ARM_CLIENT_ID` (username) & `ARM_CLIENT_SECRET` (password)
   - `AZURE_SUBSCRIPTION_ID` (**Secret text**): Azure Subscription ID
   - `AZURE_TENANT_ID` (**Secret text**): Azure Tenant ID

## Pipeline Usage
1. Create a **Pipeline** job using **Pipeline script from SCM** pointing to your GitHub repo and `Jenkinsfile`.
2. Run **Build with Parameters**:
   - **ACTION**: `init`, `plan`, `apply`, or `destroy`
   - **ENV**: `dev` or `uat`
   - **AUTO_APPROVE_AFTER_GATE**: `true` (default)
3. Approve the manual Jenkins input prompt when running `apply` or `destroy`.
4. Always run `ACTION = destroy` after testing to avoid unnecessary Azure costs.
