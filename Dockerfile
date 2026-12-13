FROM node:22-bookworm
RUN apt-get update \
  && apt-get install -y --no-install-recommends i2pd ca-certificates \
  && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/flying-tomato
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY i2pd.conf tunnels.conf server.mjs swarm.mjs protocol.mjs mirror.mjs contract.mjs zk.mjs portable.mjs fednet.mjs nodeid.mjs names.mjs relay.mjs dins-cert.mjs distributed.mjs portd.mjs runtime.mjs ./
RUN mkdir -p /data/i2p /data/keys /data/swarm /data/sites /data/mirror /data/share /data/mail /data/mailbox /data/disc \
  && chown -R i2pd:i2pd /data
VOLUME /data
USER i2pd
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 CMD ["node", "-e", "fetch('http://127.0.0.1:8787/v1/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"]
CMD ["node", "server.mjs"]
