# Use the official .NET 8.0 SDK image as the build environment
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build-env
WORKDIR /app

# Copy csproj and restore as distinct layers
COPY *.csproj ./
RUN dotnet restore


# Copy everything else and build
COPY . ./
RUN dotnet publish -c Release -o out

# Install dotnet-counters as a global tool in build-env
RUN dotnet tool install -g dotnet-counters


# Build runtime image
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build-env /app/out .
# Copy dotnet-counters tool from build-env
COPY --from=build-env /root/.dotnet /root/.dotnet
ENV PATH="${PATH}:/root/.dotnet/tools"

# Expose port 80
EXPOSE 80

# Set ASP.NET Core to listen on port 80
ENV ASPNETCORE_URLS=http://+:80

# Run the application
ENTRYPOINT ["dotnet", "dotnet-counters-sample.dll"]
