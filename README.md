# Dockerize a Simple Spring Boot App

This repo contains a minimal Spring Boot app with one route (`/`) that returns:

```
Hello Docker!
```

## Project layout
```
dockerapp/
├── Dockerfile
├── pom.xml
└── src
    ├── main
    │   ├── java/com/example/dockerapp
    │   │   ├── DockerAppApplication.java
    │   │   └── HelloController.java
    │   └── resources/application.properties
    └── test/java/com/example/dockerapp/DockerAppApplicationTests.java
```

## Prerequisites
- Docker (24+)
- (Optional) Java 17 and Maven if you want to run locally outside Docker

## Run locally (without Docker)
```bash
mvn spring-boot:run
# open http://localhost:8080/ -> Hello Docker!
```

## Build & run with Docker
From the project root:
```bash
# 1) Build the image
docker build -t hello-docker-spring:latest .

# 2) Run a container
docker run --rm -p 8080:8080 --name hello-docker hello-docker-spring:latest

# Now visit http://localhost:8080/ and you should see:
# Hello Docker!
```

## What to screenshot
Open a separate terminal and run:
```bash
docker images | head
docker ps
```
Your screenshot should show **your built image** (e.g. `hello-docker-spring:latest`) and the **running container** (e.g. `hello-docker`).

## Push to Docker Hub
Replace `YOUR_DOCKERHUB_USERNAME` with your actual username. You can also change the repo name.
```bash
# 1) Log in (will prompt for password / PAT)
docker login

# 2) Tag the image for Docker Hub
docker tag hello-docker-spring:latest YOUR_DOCKERHUB_USERNAME/hello-docker-spring:1.0.0
docker tag hello-docker-spring:latest YOUR_DOCKERHUB_USERNAME/hello-docker-spring:latest

# 3) Push
docker push YOUR_DOCKERHUB_USERNAME/hello-docker-spring:1.0.0
docker push YOUR_DOCKERHUB_USERNAME/hello-docker-spring:latest
```

### Submit
- **Docker Hub Link:** `https://hub.docker.com/r/YOUR_DOCKERHUB_USERNAME/hello-docker-spring`
- **Screenshot:** showing `docker images` (with your repo) and `docker ps` (with the running container).

## Quick verification
```bash
curl -s http://localhost:8080/
# -> Hello Docker!
```
