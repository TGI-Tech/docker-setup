# Docker Setup: .NET API in a Container

A small .NET 8 minimal API, packaged with a multi-stage Dockerfile and runnable with Docker Compose.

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

## How it works

- The **build** stage uses the .NET 8 SDK image to restore and publish the API.
- The **final** stage copies only the published output into the smaller ASP.NET runtime image.

```
├── Dockerfile
├── docker-compose.yml
└── src/Api/          # Minimal API source
```

## Author

Guy Roger Tchoffo · [Portfolio](https://tgi-tech.github.io/guytchoffo.github.io/)
