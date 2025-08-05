#!/usr/bin/bash
export PROJECT_NAME=Pyro
export DB_PASS=postgres

podman pod create --name ${PROJECT_NAME} -p 5432:5432/TCP

podman build -f Containerfile --rm -t localhost/pgdb:v0.1 

podman run -dit --rm \
    --pod ${PROJECT_NAME} \
    --name pgdb \
    -e POSTGRES_PASSWORD=${DB_PASS} \
    localhost/pgdb:v0.1
