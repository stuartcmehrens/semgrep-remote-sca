FROM semgrep/semgrep:latest

WORKDIR /app
COPY script.sh /app
RUN chmod +x /app/script.sh

ENTRYPOINT ["/app/script.sh"]