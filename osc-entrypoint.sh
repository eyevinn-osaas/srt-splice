#!/bin/bash
# OSC platform conventions for srt-splice.
# PORT     -> HTTP health endpoint (OSC reaches it over HTTP; only serves GET /healthz -> "ok")
# UDP_PORT -> public SRT UDP port (assigned per instance by the platform)
# An explicit SRT_SPLICE_HEALTH / SRT_SPLICE_LISTEN (e.g. SRT_SPLICE_HEALTH=off) wins.
: "${SRT_SPLICE_HEALTH:=0.0.0.0:${PORT:-8080}}"
: "${SRT_SPLICE_LISTEN:=0.0.0.0:${UDP_PORT:-9000}}"
export SRT_SPLICE_HEALTH SRT_SPLICE_LISTEN
echo "srt-splice: SRT on udp ${SRT_SPLICE_LISTEN}, health on ${SRT_SPLICE_HEALTH}"
exec "$@"
