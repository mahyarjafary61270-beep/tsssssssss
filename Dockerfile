FROM python:3.11-slim-bullseye AS ssl

FROM python:3.12-slim-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg libopus-dev curl ca-certificates && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir -U yt-dlp
# the bot (.NET Core 3.1) needs OpenSSL 1.1
COPY --from=ssl /usr/lib/x86_64-linux-gnu/libssl.so.1.1 /usr/lib/x86_64-linux-gnu/libcrypto.so.1.1 /usr/lib/x86_64-linux-gnu/
RUN mkdir /app && curl -fsSL https://github.com/Splamy/TS3AudioBot/releases/download/0.12.0/TS3AudioBot_linux_x64.tar.gz | tar xz -C /app
COPY Sc.cs start.sh /app/
ENV DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
CMD ["sh", "/app/start.sh"]
