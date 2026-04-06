API_GATEWAY_BINARY=apiGatewayApp

# start all containers in the background
up:
	@echo "Starting all containers in the background..."
	docker compose up -d
	@echo "All containers started successfully."

# stop all containers
down:
	@echo "Stopping all containers..."
	docker compose down
	@echo "All containers stopped successfully."

# up_build: stop all containers, build the images, and start the containers in the background
up_build: build_api_gateway
	@echo "Stopping all containers..."
	docker compose down
	@echo "All containers stopped successfully."
	@echo "Building all images..."
	docker compose up --build -d
	@echo "All images built and containers started successfully."

build_api_gateway:
	@echo "Building API Gateway binary..."
	cd ./api-gateway && env GOOS=linux GOARCH=amd64 go build -o $(API_GATEWAY_BINARY) cmd/api/main.go
	@echo "API Gateway binary built successfully."