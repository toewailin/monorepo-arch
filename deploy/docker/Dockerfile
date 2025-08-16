# Use the official Go image as the base image
FROM golang:1.18 AS build

# Set the working directory inside the container
WORKDIR /app

# Copy the Go modules files
COPY go.mod go.sum ./

# Download all dependencies (this will be cached if the go.mod and go.sum are not changed)
RUN go mod tidy

# Copy the entire project into the container
COPY . .

# Build the Go binary for both project1 and project2
RUN go build -o /bin/project1 cmd/project1/main.go
RUN go build -o /bin/project2 cmd/project2/main.go

# Final image with necessary runtime environment
FROM golang:1.18

# Set the working directory inside the container
WORKDIR /app

# Copy the built binaries from the build stage
COPY --from=build /bin/project1 /bin/project2 /bin/

# Copy necessary certificates
COPY certs /etc/ssl/certs/

# Copy the config files (if needed, can be adjusted based on environment variables or secrets management)
COPY config /app/config/

# Set up environment variables (if needed, modify with your actual variables)
ENV DB_HOST=your_db_host
ENV DB_USER=your_db_user
ENV DB_PASSWORD=your_db_password
ENV REDIS_HOST=your_redis_host
ENV REDIS_PORT=6379

# Expose the ports your services will run on (adjust based on your services)
EXPOSE 8080

# Command to run your service (you can specify which service to run based on the environment or argument)
CMD ["/bin/project1"]  # For running project1 by default
# Or use entrypoint if you want to run both services with commands:
# ENTRYPOINT ["/bin/project1", "/bin/project2"]
