# Docker Setup: .NET API in a Container

[![CI](https://github.com/TGI-Tech/docker-setup/actions/workflows/ci.yml/badge.svg)](https://github.com/TGI-Tech/docker-setup/actions/workflows/ci.yml)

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

## Architecture

```mermaid
flowchart LR
    U[Client] --> S[Service<br/>port 80]
    subgraph Kubernetes
      S --> P1[API copy 1<br/>port 8080]
      S --> P2[API copy 2<br/>port 8080]
    end
    K[Health probes] -.->|/health| P1
    K -.->|/health| P2
```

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

## Automatic checks

On every change, [GitHub Actions](.github/workflows/ci.yml) builds the container, tests its endpoints and installs the Helm chart on a temporary Kubernetes cluster.

## Troubleshooting

| Problem | Cause and fix |
|---|---|
| `port is already allocated` | Another program uses port 8080. Run with `-p 8081:8080` and open port 8081. |
| Pod shows `ErrImagePull` or `ImagePullBackOff` | The cluster cannot see your local image. Load it into the cluster (see above). |
| Pod shows `CreateContainerConfigError` | The image must run as a non-root user. Rebuild it from this Dockerfile. |
| Pod is running but not ready | Check the app with `kubectl logs` and the events with `kubectl describe pod`. |

## Author

Guy Roger Tchoffo · [Portfolio](https://tgi-tech.github.io/guytchoffo.github.io/)
