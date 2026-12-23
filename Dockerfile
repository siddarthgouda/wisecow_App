FROM ubuntu:24.04
RUN apt-get update \
 && apt-get install -y --no-install-recommends fortune-mod fortunes-min cowsay netcat-openbsd \
 && rm -rf /var/lib/apt/lists/*
ENV PATH="/usr/games:${PATH}"
WORKDIR /app
COPY --chown=10001:10001 wisecow.sh .
RUN chown 10001:10001 /app && chmod +x wisecow.sh
USER 10001
EXPOSE 4499
CMD ["./wisecow.sh"]
