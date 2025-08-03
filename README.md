# dotnet-counters-sample

This is a sample C# .NET 8.0 Web API project. It includes a Dockerfile for building and running the API in a Debian-based container.

## Running Locally

1. **Build and run with .NET CLI:**
   ```powershell
   dotnet run
   ```
   The API will be available at http://localhost:5000 or http://localhost:8080 (check output).

2. **Build and run with Docker:**
   ```powershell
   docker build -t dotnet-counters-sample .
   docker run -p 8080:80 dotnet-counters-sample
   ```
   The API will be available at http://localhost:8080

## Project Structure
- `Program.cs`: Main entry point for the minimal API.
- `Dockerfile`: Container build instructions (Debian-based).

## Requirements
- [.NET 8.0 SDK](https://dotnet.microsoft.com/en-us/download/dotnet/8.0)
- [Docker](https://www.docker.com/)
