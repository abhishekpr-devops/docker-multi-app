# Docker Multi App

A simple multi-container Docker project with:
- Python Flask backend
- Nginx reverse proxy

## Files
- app.py
- Dockerfile.backend
- Dockerfile.nginx
- nginx.conf
- README.md

## Build backend
docker build -t backend-app -f Dockerfile.backend .

## Run backend
docker run -d --name backend --network my-network backend-app

## Build nginx
docker build -t nginx-proxy -f Dockerfile.nginx .

## Run nginx
docker run -d --name nginx --network my-network -p 8085:80 nginx-proxy

## Verify
curl localhost:8085

## What I learned
- How to build two Docker images
- How containers communicate on a Docker network
- How nginx reverse proxy works
