#!/bin/bash

# Crear red personalizada
docker network create shared-net

# Recrear ambos en la red personalizada
docker rm -f host-app bridge-app

docker run -d --name host-app \
--network shared-net \
alpine:latest sleep 3600

docker run -d --name bridge-app \
--network shared-net \
alpine:latest sleep 3600

# Ahora pueden comunicarse
docker exec host-app ping -c 4 bridge-app