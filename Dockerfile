FROM searxng/searxng:latest

# SearXNG's official container listens on port 8080 and reads
# configuration from /etc/searxng/settings.yml.
COPY searxng/settings.yml /etc/searxng/settings.yml

EXPOSE 8080
