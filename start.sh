#!/bin/bash

cd /home/kf2/KF2Server

GAME_MAP=${KF2_MAP:-KF-BurningParis}
GAME_PORT=${KF2_PORT:-7777}
QUERY_PORT=${KF2_QUERY_PORT:-27015}
WEBADMIN_PORT=${KF2_WEBADMIN_PORT:-8080}
SERVER_NAME=${KF2_SERVER_NAME:-"Docker KF2 Server"}
MAX_PLAYERS=${KF2_MAX_PLAYERS:-6}
DIFFICULTY=${KF2_DIFFICULTY:-Normal}
SERVER_PASSWORD=${KF2_PASSWORD:-""}

EXTRA_ARGS=""

if [ -n "$SERVER_PASSWORD" ]; then
    EXTRA_ARGS="${EXTRA_ARGS}?GamePassword=${SERVER_PASSWORD}"
fi

/home/kf2/KF2Server/Binaries/Win64/KFGameSteamServer.bin.x86_64 "${GAME_MAP}" \
    "?game=KFGameContent.KFGameInfo_Survival" \
    "?Port=${GAME_PORT}" \
    "?QueryPort=${QUERY_PORT}" \
    "?WebAdminPort=${WEBADMIN_PORT}" \
    "?ServerName=${SERVER_NAME}" \
    "?MaxPlayers=${MAX_PLAYERS}" \
    "?Difficulty=${DIFFICULTY}" \
    "${EXTRA_ARGS}" \
    -log
