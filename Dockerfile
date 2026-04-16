FROM debian:stable-slim

RUN apt-get update && apt-get install -y wget curl ca-certificates && rm -rf /var/lib/apt/lists/*

RUN wget https://github.com/honeygain/honeygain-docker/releases/latest/download/honeygain -O /usr/bin/honeygain && chmod +x /usr/bin/honeygain

RUN curl -L https://github.com/traffmonetizer/cli_v2/releases/latest/download/traffmonetizer-cli-v2-linux-x64 -o /usr/bin/traffmonetizer && chmod +x /usr/bin/traffmonetizer

CMD /usr/bin/traffmonetizer start accept --token "HOpHl53qEnNVoVqGu9BqHTy3QAkeCK3vsuTqvo6lfMY=" & \
    /usr/bin/honeygain -tou-accept -email "saenzerickalberto66@gmail.com" -pass "Cdworld1!" -device "KOYEB_WORKER_01" && \
    tail -f /dev/null
