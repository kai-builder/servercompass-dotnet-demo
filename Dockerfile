# syntax=docker/dockerfile:1
#
# Multi-stage ASP.NET 8 build.
# Stage 1 (builder): restore dependencies then publish on SDK image.
# Stage 2 (runtime): minimal ASP.NET runtime-only image.

# ── Stage 1: build ────────────────────────────────────────────────────────────
FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine AS builder

WORKDIR /app

# Copy project file first for dependency caching - cached unless .csproj changes
COPY ServerCompassDemo.csproj ./

# Restore dependencies - cached unless .csproj changes
RUN dotnet restore --runtime linux-musl-x64

# Copy remaining source files
COPY . ./

# Publish self-contained release binary
RUN dotnet publish ServerCompassDemo.csproj \
    --configuration Release \
    --runtime linux-musl-x64 \
    --self-contained false \
    --output /app/publish \
    --no-restore

# ── Stage 2: runtime ──────────────────────────────────────────────────────────
FROM mcr.microsoft.com/dotnet/aspnet:8.0-alpine AS runtime

WORKDIR /app

ENV PORT=8080
ENV ASPNETCORE_URLS=http://+:8080
ENV DOTNET_RUNNING_IN_CONTAINER=true

# Copy published output from builder
COPY --from=builder /app/publish ./

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD wget -qO- http://localhost:8080/health || exit 1

ENTRYPOINT ["dotnet", "ServerCompassDemo.dll"]
