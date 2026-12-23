# Wisecow on Kubernetes

Containerised version of [wisecow](https://github.com/nyrahul/wisecow), deployed on Kubernetes (k3d) with TLS and a GitHub Actions pipeline.

## Layout

    wisecow.sh                    application
    Dockerfile                    container image
    k8s/                          deployment, service, ingress
    .github/workflows/ci-cd.yaml  build, push and deploy
    scripts/                      health checker and log analyzer
    samples/access.log            small log for trying the analyzer

## Run with Docker

    docker build -t wisecow .
    docker run --rm -p 4499:4499 wisecow
    curl http://localhost:4499

## Cluster setup (once)

    k3d cluster create wisecow -p "443:443@loadbalancer"

    openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
      -keyout tls.key -out tls.crt -subj "/CN=wisecow.local" \
      -addext "subjectAltName=DNS:wisecow.local"
    kubectl create secret tls wisecow-tls --cert=tls.crt --key=tls.key

    echo "127.0.0.1 wisecow.local" | sudo tee -a /etc/hosts

## CI/CD

A push to `main` builds the image, pushes it to GHCR tagged with the commit SHA, and deploys it.

The deploy job needs a self-hosted runner on the machine running the cluster (Settings > Actions > Runners). The GHCR package must be public so the cluster can pull it.

## Check the deployment

    kubectl get pods,svc,ingress
    curl -k https://wisecow.local

The certificate is self-signed, hence `-k`.

## Scripts

Health checker (2xx/3xx is UP, anything else is DOWN with exit code 1):

    ./scripts/health_check.sh https://wisecow.local -k

Log analyzer (Apache/Nginx combined format):

    ./scripts/log_analyzer.sh samples/access.log
