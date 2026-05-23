# aws-kubectl

[![Docker](https://img.shields.io/badge/Docker-image-2496ED?logo=docker&logoColor=white)](https://www.docker.com/)
[![Amazon Linux 2](https://img.shields.io/badge/Amazon_Linux-2-FF9900?logo=amazon-aws&logoColor=white)](https://aws.amazon.com/amazon-linux-2/)
[![kubectl](https://img.shields.io/badge/kubectl-1.27.3-326CE5?logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Custom Docker image used by CI/CD pipelines that need both **AWS CLI v2** and **kubectl** in the same job — typically to update kubeconfig from EKS and apply Kubernetes manifests in a single stage.

> Part of the [Whodo](https://whodo.com.br/) platform tooling.

## What it includes

- **Base:** `amazonlinux:2`
- **AWS CLI v2** (installed via `pip3`)
- **kubectl** `v1.27.3` (downloaded from the official Kubernetes release)
- **Utilities:** `unzip`, `curl`, `jq`, `tar`, `gzip`, `python3`

`ENTRYPOINT` is intentionally empty so the image can be used directly in a GitLab CI `image:` block.

## Use in GitLab CI

```yaml
deploy:
  image:
    name: registry.gitlab.com/whodo-projects/docker/aws-kubectl:latest
    entrypoint: [""]
  script:
    - aws eks update-kubeconfig --region $AWS_REGION --name $EKS_CLUSTER_NAME
    - kubectl apply -f k8s/
```

Provide AWS credentials and the EKS cluster name via CI variables — never bake them into the image.

## Use locally

```bash
docker build -t aws-kubectl .
docker run --rm -it \
  -e AWS_ACCESS_KEY_ID=... \
  -e AWS_SECRET_ACCESS_KEY=... \
  -e AWS_REGION=... \
  aws-kubectl \
  bash
```

## Author

**Lucas Damas Correa**
- GitHub: [@lucasdcorrea1](https://github.com/lucasdcorrea1)
- LinkedIn: [lucas-damas](https://www.linkedin.com/in/lucas-damas/)

Released under the [MIT License](LICENSE).
