# ==========================================
# 1. Angular build
# ==========================================
FROM node:22 AS angular-build

WORKDIR /src/ClientApp

COPY ClientApp/package*.json ./

RUN npm ci

COPY ClientApp/ ./

RUN npm run build -- --configuration production


# ==========================================
# 2. ASP.NET Core build
# ==========================================
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build

ARG BUILD_CONFIGURATION=Release

WORKDIR /src

COPY ["BookCart.csproj", "./"]

RUN dotnet restore "./BookCart.csproj"

COPY . .

RUN dotnet publish "./BookCart.csproj" \
    -c $BUILD_CONFIGURATION \
    -o /app/publish \
    /p:UseAppHost=false


# ==========================================
# 3. Final image
# ==========================================
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

# Copy Angular build into wwwroot
COPY --from=angular-build /src/ClientApp/dist/browser/ ./wwwroot/

EXPOSE 8080

ENTRYPOINT ["dotnet", "BookCart.dll"]