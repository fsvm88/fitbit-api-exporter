#!/bin/bash

source dev_vars
docker run -it --network fitbit-net -v$(pwd)/../fitbit-data:/dump --add-host=host.docker.internal:172.18.0.1 -eDB_HOST=host.docker.internal -eDB_PORT=$DB_PORT -eDB_USER=$DB_USER -eDB_PASSWORD=$DB_PASSWORD -eDB_NAME=$DB_NAME registry.gitlab.com/fsvm88/fitbit-api-exporter:latest /fitbit_export_loader.py
