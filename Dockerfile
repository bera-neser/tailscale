FROM tailscale/tailscale:latest

ENV TS_USERSPACE=true
ENV TS_STATE_DIR=/var/lib/tailscale
ENV TS_TAILSCALED_EXTRA_ARGS="--debug=0.0.0.0:10000"

ENTRYPOINT ["/usr/bin/env", "-u", "KUBERNETES_SERVICE_HOST", "/usr/local/bin/containerboot"]
