# ASP.NET Demo - Server Compass

> A production-ready ASP.NET 8 application template for self-hosting with [Server Compass](https://servercompass.app/)

This demo shows how to install ASP.NET, self host .NET web apps, and deploy ASP.NET to a VPS using [Server Compass](https://servercompass.app/) - the modern platform for self-hosted server management.

## Quick Start

### Local Development

```bash
cp .env.example .env
dotnet run
```

Visit [http://localhost:8080](http://localhost:8080)

### Docker

```bash
# Build
docker build -t servercompass-dotnet-demo .

# Run
docker run -p 8080:8080 --env-file .env servercompass-dotnet-demo
```

## Environment Variables

| Variable | Description | Public |
|----------|-------------|--------|
| `APP_NAME` | Application display name | Yes |
| `API_URL` | Server Compass API endpoint | Yes |
| `ENVIRONMENT` | Deployment environment | Yes |
| `VERSION` | Application version | Yes |
| `DATABASE_URL` | PostgreSQL connection string | No |
| `API_SECRET_KEY` | API authentication secret | No |

Public variables are rendered on the landing page. `DATABASE_URL` and `API_SECRET_KEY` are loaded server-side only and never exposed to the browser.

## Endpoints

| Route | Description |
|-------|-------------|
| `GET /` | Landing page with public env vars |
| `GET /api/env` | JSON response with public env vars |
| `GET /health` | Health check (`{"status":"ok"}`) |

## Project Structure

```
.
├── Program.cs                  # Minimal API - all routes inline
├── ServerCompassDemo.csproj    # Project file targeting net8.0
└── Dockerfile
```

## Deploy to Your VPS

Deploy this ASP.NET application to any VPS in minutes with [Server Compass](https://servercompass.app/) - the modern way to self host .NET applications.

1. Push this repo to GitHub
2. Connect your VPS in Server Compass
3. Point Server Compass at your repo
4. Set your environment variables
5. Deploy

Server Compass handles Docker builds, port mapping, SSL, and zero-downtime restarts so you can focus on your app.

## Deployed with Server Compass

[Server Compass](https://servercompass.app/) makes it simple to deploy ASP.NET to a VPS, manage environment variables, and keep your self-hosted .NET apps running reliably.

---

**Keywords:** self host ASP.NET, deploy ASP.NET to VPS, install dotnet, self-hosted .NET, ASP.NET docker deployment, self host dotnet
