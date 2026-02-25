FROM --platform=linux/amd64 debian:bookworm-slim AS runtime-deps

FROM --platform=linux/amd64 scratch

COPY opencode /opencode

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

ENTRYPOINT ["/opencode"]
CMD ["pro"]
