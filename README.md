# GCP GKE Cluster

Terraform project for provisioning a Google Cloud GKE cluster and supporting VPC networking.

This repository deploys:
- A VPC network using `terraform-google-modules/network/google`
- A GKE cluster using `terraform-google-modules/kubernetes-engine/google`
- Optional addon deployments in `addons/` for Helm-based workloads such as Cert-Manager, Argo CD, and Grafana/Prometheus

## Repository layout

- `backend.tf` - Terraform backend configuration for remote state (if applicable)
- `providers.tf` - Provider blocks for Google, Kubernetes, and Helm
- `variables.tf` - Root variables used by the cluster deployment
- `terraform.tfvars` - Example input values for this project
- `modules.tf` - Root module composition for `vpc` and `gke-cluster`
- `outputs.tf` - Root outputs exposed after deployment
- `modules/vpc` - Submodule for the VPC network using the official Google Network module
- `modules/gke-cluster` - Submodule for the GKE cluster using the official Google Kubernetes Engine module
- `addons/` - Optional addon deployment directory that connects to the created cluster and installs extra services

## Prerequisites

- Terraform installed (recommended version 1.4+)
- Google Cloud SDK (`gcloud`) installed and authenticated
- A GCP project with the following APIs enabled:
  - `compute.googleapis.com`
  - `container.googleapis.com`
  - `iam.googleapis.com`
  - `serviceusage.googleapis.com`
- Application credentials configured, for example:
  ```bash
  gcloud auth application-default login
  ```

## Setup

1. Review `terraform.tfvars` and update values for your environment.
2. Ensure the selected `region` and `zones` are valid for your GCP project.
3. If you want to store state remotely, configure `backend.tf` before running Terraform.

## Deploy the cluster

From the repository root:

```bash
terraform init
terraform plan
terraform apply
```

## Destroy the cluster

To remove the resources:

```bash
terraform destroy
```

## Root variables

Key root variables used by the deployment:

- `project_id` - GCP project ID to deploy resources into
- `region` - GCP region for the cluster and network
- `zones` - List of zones for the GKE cluster
- `network_name` - Name of the VPC network
- `subnets` - List of subnets to create in the network
- `secondary_ranges` - Secondary IP ranges used by GKE for pods and services
- `cluster_name` - Name of the GKE cluster
- `k8s_version` - Kubernetes version for the cluster
- `tags` - Map of labels/tags applied to resources

The example `terraform.tfvars` defines a single subnet and secondary ranges for `pod-range` and `service-range`.

> Note: The cluster module currently uses the first subnet in the `subnets` list as the GKE subnetwork.

## Outputs

The root module exposes the following outputs:

- `network_name` - Created VPC network name
- `subnets` - Created subnets
- `cluster_name` - GKE cluster name
- `cluster_endpoint` - GKE API endpoint
- `cluster_ca_certificate` - Cluster CA certificate (sensitive)
- `identity_provider` - GKE identity provider namespace

## Addons

The `addons/` directory can be used to install additional services into the created GKE cluster.

It contains:
- `cert-manager`
- `argocd`
- `grafana-prometheus`

To deploy addons, update `addons/terraform.tfvars` with your `project_id`, `region`, `cluster_name`, and `grafana_admin_password`, then run:

```bash
cd addons
terraform init
terraform plan
terraform apply
```

The addon deployment uses a `google_container_cluster` data source to connect to the existing cluster and deploy Helm charts via the Kubernetes provider.

## Notes

- The GKE cluster is configured with `remove_default_node_pool = true` and a custom node pool named `node-pool-v1`.
- The default node pool uses `e2-standard-2` instances with autoscaling between 1 and 3 nodes.
- The cluster is configured to use secondary IP ranges named `pod-range` and `service-range` for pod and service IPs.
- The repository is designed for a GCP environment; any AWS-related addon module docs are not directly relevant to this root deployment.

## Further customization

To customize the cluster, adjust values in `variables.tf` and provide overrides in `terraform.tfvars`.

If you want to add more node pools, change the `node_pools` block in `modules/gke-cluster/cluster.tf`.

## License

This repository does not include a license file. Add one if you intend to share or publish this project.
