# Inam SearXNG

Standalone SearXNG service for the Inam Tamil Plagiarism Checker.

## Deploy on Render

1. Create a new **Web Service** from this repository.
2. Select **Docker** as the runtime.
3. Use the repository root as the Docker build context.
4. Add the environment variable `SEARXNG_SECRET` with a long, random secret value.
5. Deploy the service.

SearXNG listens on port `8080`. Keep the service port and settings consistent.

## Connect Inam API

After this service is live, set this variable on the existing `inam-tamil-plagiarism-api` Render service:

```text
SEARXNG_BASE_URL=https://YOUR-SEARXNG-SERVICE.onrender.com
```

Use the public HTTPS URL assigned by Render.

## Security

- Never commit `SEARXNG_SECRET` or other credentials.
- Configure secrets only in Render.
- Review SearXNG's public-instance security guidance before exposing the service broadly.

## Health check

Open the service root URL after deployment. The SearXNG search interface should load.
