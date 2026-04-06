#!/bin/bash
docker network create my-network 2>/dev/null
docker rm -f backend nginx 2>/dev/null
docker build -t backend-app -f Dockerfile.backend .
docker build -t nginx-proxy -f Dockerfile.nginx .
docker run -d --name backend --network my-network backend-app
docker run -d --name nginx --network my-network -p 8085:80 nginx-proxy
