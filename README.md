# aws-kubectl Docker Image

Custom Docker image based on Amazon Linux 2, with:
- AWS CLI v2 (via pip3)
- kubectl v1.27.3
- Support for `aws eks update-kubeconfig` and `kubectl apply`

## Usage in GitLab CI

```yaml
image:
  name: registry.gitlab.com/whodo-projects/docker/aws-kubectl:latest
  entrypoint: [""]
```

Ensure you provide AWS credentials and the correct EKS cluster name.