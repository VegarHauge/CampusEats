# Use the official .NET 8 runtime as the base image for running the app
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 5268

# Use the official .NET 8 SDK for building the app
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy the project file and restore dependencies
COPY ["SmaHauJenHoaVij.csproj", "."]
RUN dotnet restore "SmaHauJenHoaVij.csproj"

# Copy the rest of the application code
COPY . .

# Build the application
RUN dotnet build "SmaHauJenHoaVij.csproj" -c Release -o /app/build

# Publish the application
FROM build AS publish
RUN dotnet publish "SmaHauJenHoaVij.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Final stage: copy the published app to the runtime image
FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .

# Ensure wwwroot is copied from the build context (in case publish didn't include it)
COPY --from=build /src/wwwroot ./wwwroot

# Create directory for SQLite database
RUN mkdir -p /app/Infrastructure/Data

# Set environment variables
ENV ASPNETCORE_ENVIRONMENT=Production
ENV ASPNETCORE_URLS=http://+:5268

ENTRYPOINT ["dotnet", "SmaHauJenHoaVij.dll"]