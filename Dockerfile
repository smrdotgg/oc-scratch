# DOWNLOAD OPENCODE
FROM --platform=linux/amd64 debian:bookworm-slim AS downloader

RUN apt-get update && apt-get install -y curl tar && rm -rf /var/lib/apt/lists/*

RUN curl -L "https://github.com/anomalyco/opencode/releases/latest/download/opencode-linux-x64.tar.gz" \
    -o /tmp/opencode-linux-x64.tar.gz && \
    tar -xzf /tmp/opencode-linux-x64.tar.gz -C /tmp && \
    chmod +x /tmp/opencode

# WE NEED LIKE 5 DEPENDENCIES
FROM --platform=linux/amd64 debian:bookworm-slim AS runtime-deps

FROM --platform=linux/amd64 scratch

COPY --from=downloader /tmp/opencode /opencode

# THE 5 DEPENDENCIES
COPY --from=runtime-deps /lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2
COPY --from=runtime-deps /usr/lib/x86_64-linux-gnu/libc.so.6 /lib/x86_64-linux-gnu/libc.so.6
COPY --from=runtime-deps /usr/lib/x86_64-linux-gnu/libdl.so.2 /lib/x86_64-linux-gnu/libdl.so.2
COPY --from=runtime-deps /usr/lib/x86_64-linux-gnu/libm.so.6 /lib/x86_64-linux-gnu/libm.so.6
COPY --from=runtime-deps /usr/lib/x86_64-linux-gnu/libpthread.so.0 /lib/x86_64-linux-gnu/libpthread.so.0

ENV HOME=/root
ENV TERM=xterm-256color

WORKDIR /tmp
WORKDIR /root
WORKDIR /pro
WORKDIR /

# RUN OPENCODE
ENTRYPOINT ["/opencode"]
CMD ["pro"]
