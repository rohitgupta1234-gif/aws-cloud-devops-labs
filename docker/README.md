# Docker Learning Exercise

A minimal, zero-dependency Python HTTP health-check service containerized with Docker.

## Build & Run Locally

```bash
docker build -t devops-lab-demo .
docker run --rm -p 8080:8080 devops-lab-demo
```

Verify the endpoint in another terminal:

```bash
curl http://localhost:8080
```
