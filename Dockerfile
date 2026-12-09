FROM registry.access.redhat.com/ubi9/python-312-minimal:latest

WORKDIR /opt/app-root/src

# The server uses only Python standard library modules (no pip requirements needed)
COPY --chown=1001:0 server.py index.html ./

ENV PORT=8088 \
    PYTHONUNBUFFERED=1

EXPOSE 8088

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD python3 -c "import urllib.request; urllib.request.urlopen('http://localhost:8088/api/health')" || exit 1

CMD ["python3", "server.py"]
