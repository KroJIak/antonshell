#!/usr/bin/env bash
# Storefront watchdog template.
#
# Restores the storefront in two steps: first restarts a stuck backend
# container, and only if that does not help reboots the host.
#
# Checks the container address: backend ports are not published on the host,
# so localhost:8000 is not reachable there.
set -u

STATE_DIR="${STATE_DIR:-/var/lib/site-watchdog}"
STATE_FILE="${STATE_DIR}/failures"
RESTART_MARKER="${STATE_DIR}/restarted"
LOG_FILE="${LOG_FILE:-/var/log/site-watchdog.log}"
BACKEND_CONTAINER="${BACKEND_CONTAINER:-antonshell-backend-1}"
BACKEND_PORT="${BACKEND_PORT:-8000}"
FAILURES_TO_RESTART=3
FAILURES_TO_REBOOT=10

log() {
  printf '%s %s\n' "$(date -Is)" "$*" >>"${LOG_FILE}"
}

mkdir -p "${STATE_DIR}"

failures=0
if [ -f "${STATE_FILE}" ]; then
  failures="$(cat "${STATE_FILE}" 2>/dev/null || echo 0)"
  case "${failures}" in
    ''|*[!0-9]*) failures=0 ;;
  esac
fi

container_running() {
  [ "$(docker inspect -f '{{.State.Running}}' "${BACKEND_CONTAINER}" 2>/dev/null || echo false)" = "true" ]
}

backend_answers() {
  local ip
  container_running || return 1
  ip="$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "${BACKEND_CONTAINER}" 2>/dev/null || true)"
  [ -n "${ip}" ] || return 1
  curl -fsS --max-time 8 -o /dev/null "http://${ip}:${BACKEND_PORT}/health"
}

if backend_answers; then
  if [ "${failures}" -gt 0 ]; then
    log "backend is answering again after ${failures} failed checks"
  fi
  echo 0 >"${STATE_FILE}"
  rm -f "${RESTART_MARKER}"
  exit 0
fi

failures=$((failures + 1))
echo "${failures}" >"${STATE_FILE}"
log "backend is not answering (check ${failures})"

# First step: restart the container. If Docker is already restarting it
# according to the restart policy, wait.
if [ "${failures}" -eq "${FAILURES_TO_RESTART}" ] && [ ! -f "${RESTART_MARKER}" ]; then
  touch "${RESTART_MARKER}"
  if container_running; then
    log "container is running but not answering - restarting it"
    timeout 120 docker restart "${BACKEND_CONTAINER}" >/dev/null 2>&1 || true
  else
    log "container is not running - waiting for Docker auto-restart"
  fi
  exit 0
fi

if [ "${failures}" -lt "${FAILURES_TO_REBOOT}" ]; then
  exit 0
fi

# A build or deploy temporarily stops containers and loads the CPU - a reboot
# at that moment would only interrupt the work.
if pgrep -f "docker build|buildkit|buildx|npm ci|npm run build|vite build" >/dev/null 2>&1; then
  log "reboot postponed: build or deploy is in progress"
  echo 0 >"${STATE_FILE}"
  exit 0
fi

log "backend failed ${failures} checks in a row and restart did not help - rebooting host"
echo 0 >"${STATE_FILE}"
systemctl reboot
