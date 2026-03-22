Asset Proxy

Description 
Asset proxy that retrieves private assets from S3 via a backend Lambda and serves them through a global CDN.

Design:
- OIDC for Auth: I'm using OpenID Connect to authenticate GitHub Actions with AWS.
- Multi-stage Docker: The build happens in a golang:alpine stage. The runtime uses the provided.al2023 base.
- Arm64: Targeted Graviton (arm64) as requested.
- Environment Injection: The Go handler needs a BUCKET_NAME env var, which is passed in directly from the CloudFormation stack to keep the code portable. 

Project Structure
- /cmd/proxy/main.go: The actual proxy logic.
- infrastructure.yaml: The full AWS stack (S3 -> IAM -> Lambda -> CF).
- Dockerfile: Multi-stage build for the Lambda container.
- .github/workflows/deploy.yml: The pipeline that builds the image and pushes to ECR.
