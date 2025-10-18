# -------------------------
# Stage 1: Build Go backend
# -------------------------
FROM golang:1.16 AS gobuilder
WORKDIR /app
COPY ./server ./server
COPY ./cmd ./cmd
COPY config.go .
COPY go.mod .
COPY go.sum .
RUN go mod download
RUN go build -o bin/server ./cmd/server

# -------------------------
# Stage 2: Build React frontend (Snowpack)
# -------------------------
FROM node:18.18.0 AS webbuilder
WORKDIR /web

# Copy package.json first for caching
COPY ./web/package*.json ./

# Install dependencies, ignoring peer deps conflicts
RUN npm install --legacy-peer-deps

# Copy the rest of the frontend
COPY ./web ./

# Set build-time WebSocket endpoint
ARG REACT_APP_WEBSOCKET_ENDPOINT="ws://localhost:8282/query"
ENV REACT_APP_WEBSOCKET_ENDPOINT=${REACT_APP_WEBSOCKET_ENDPOINT}

# Build static files
RUN npm run build

# -------------------------
# Stage 3: Final runtime image
# -------------------------
FROM golang:1.16
WORKDIR /

# Copy Go server
COPY --from=gobuilder /app/bin/server ./server

# Copy React build
COPY --from=webbuilder /web/build /static

# Copy startup script
COPY run.sh .

# Install Bash, uuid-runtime, sqlite3
RUN apt-get update && apt-get install -y bash uuid-runtime sqlite3

EXPOSE 8282
CMD ["bash", "run.sh"]
