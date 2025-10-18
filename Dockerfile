# Build Go module
FROM golang:1.16 AS gobuilder
WORKDIR /app
COPY ./server ./server
COPY ./cmd ./cmd
COPY config.go .
COPY go.mod .
COPY go.sum .
RUN go mod download
RUN go build -o bin/server ./cmd/server

# Build Web resources
FROM node:14.16.1 AS webbuilder
WORKDIR /web
COPY /web .
# Use a build-time argument for the WebSocket endpoint.
# Default is set for local development.
ARG REACT_APP_WEBSOCKET_ENDPOINT="ws://localhost:8282/query"
ENV REACT_APP_WEBSOCKET_ENDPOINT=${REACT_APP_WEBSOCKET_ENDPOINT}
RUN npm install
RUN npm run build

# Build final image
# Need to use Golang image, as SQLite requires CGO,
# and cannot be created a standalone executable
FROM golang:1.16
WORKDIR /
COPY --from=gobuilder /app/bin/ ./
COPY --from=webbuilder /web/build ./static
COPY run.sh .
RUN apt-get update && apt-get install -y uuid-runtime
# The HOST and PORT should be set at runtime, not build time.
# This makes the image portable.
EXPOSE 8282
CMD ["sh", "run.sh"]
