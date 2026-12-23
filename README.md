# Docker Setup: .NET API in a Container

A small .NET 8 minimal API, packaged with a multi-stage Dockerfile. Run it with Docker Compose, or deploy it to Kubernetes with the included Helm chart.

## Run it

You need [Docker](https://docs.docker.com/get-docker/).

```bash
git clone https://github.com/TGI-Tech/docker-setup.git
cd docker-setup
docker compose up --build
```

Or without Compose:

```bash
docker build -t docker-setup .
docker run --rm -p 8080:8080 docker-setup
```

## Endpoints

| URL | Response |
|---|---|
| http://localhost:8080/ | `API is running inside Docker!` |
| http://localhost:8080/hello | `{"message":"Hello from Dockerized .NET API!"}` |
| http://localhost:8080/health | `Healthy` |

## Deploy to Kubernetes

You need [Helm](https://helm.sh/docs/intro/install/) and a local cluster, such as the one built into Docker Desktop.

```bash
docker build -t docker-setup:local .
helm install demo ./chart
kubectl port-forward service/demo 8080:80
```

Some local clusters need the image loaded first. With kind, run `kind load docker-image docker-setup:local`.

Remove it with `helm uninstall demo`.

## How it works

- The **build** stage uses the .NET 8 SDK image to restore and publish the API.
- The **final** stage copies only the published output into the smaller ASP.NET runtime image and runs as a non-root user.
- Kubernetes uses `/health` to check that each copy of the API is ready and running.

```
├── Dockerfile
├── docker-compose.yml
├── chart/            # Helm chart
└── src/Api/          # Minimal API source
```

## Author

Guy Roger Tchoffo · [Portfolio](https://tgi-tech.github.io/guytchoffo.github.io/)
