#!/bin/bash

source dev_vars
docker run -it --add-host host.docker.internal:$(docker network inspect fitbit-net -f "{{(index .IPAM.Config 0).Gateway}}") --network fitbit-net -v$(pwd)/../fitbit-data:/dump -eDB_HOST=$DB_HOST -eDB_PORT=$DB_PORT -eDB_USER=$DB_USER -eDB_PASSWORD=$DB_PASSWORD -eDB_NAME=$DB_NAME registry.gitlab.com/fsvm88/fitbit-api-exporter:latest /fitbit_export_loader.py
