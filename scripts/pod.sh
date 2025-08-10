#!/usr/bin/bash
podman pod create --name ${PROJECT_NAME} -p 5432:5432/TCP

podman build -f Containerfile.vector --rm -t localhost/pgdb:v0.1 

podman run -dit --rm \
    --pod ${PROJECT_NAME} \
    --name pgdb \
    -e POSTGRES_PASSWORD=${DB_PASS} \
    localhost/pgdb:v0.1
