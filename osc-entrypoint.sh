#!/bin/bash
# OSC platform conventions for srt-splice.
# PORT     -> HTTP health endpoint (OSC probes it over HTTP)
# UDP_PORT -> public SRT UDP port (assigned per instance by the platform)
export SRT_SPLICE_HEALTH="0.0.0.0:${PORT:-8080}"
export SRT_SPLICE_LISTEN="0.0.0.0:${UDP_PORT:-9000}"
echo "srt-splice: SRT on udp ${SRT_SPLICE_LISTEN}, health on tcp ${SRT_SPLICE_HEALTH}"
exec "$@"
