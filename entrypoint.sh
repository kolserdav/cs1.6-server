#!/bin/bash
set -e

STEAMCMD="/steamcmd/steamcmd.sh"
HLDS_DIR="/hlds"
CSTRIKE_DIR="${HLDS_DIR}/cstrike"

# install/update HLDS if not present
if [ ! -f "${HLDS_DIR}/hlds_run" ]; then
  echo "Installing/updating HLDS..."
  ${STEAMCMD} +login anonymous +force_install_dir ${HLDS_DIR} +app_update 90 validate +quit
fi

# ensure cfg dir exists
mkdir -p ${CSTRIKE_DIR}/cfg

# render server.cfg from template using env vars
if [ ! -f "${CSTRIKE_DIR}/cfg/server.cfg" ]; then
  envsubst < /server.cfg.template > ${CSTRIKE_DIR}/cfg/server.cfg
fi

# run hlds
exec ${HLDS_DIR}/hlds_run -game cstrike +maxplayers ${MAXPLAYERS} +map ${MAP} +port ${PORT}