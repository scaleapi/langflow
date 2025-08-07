#!/bin/bash

# Script to run Langflow from local code using Docker

set -e

echo "🚀 Building and running Langflow from local code..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Build and run using docker-compose
echo "📦 Building Docker image from local code..."
docker-compose -f docker-compose.scale.yml build

echo "🐳 Starting Langflow services..."
docker-compose -f docker-compose.scale.yml up -d

echo "✅ Langflow is starting up!"
echo ""
echo "🌐 Access Langflow at: http://localhost:7860"
echo "📊 Database is available at: localhost:5432"
echo ""
echo "📋 Useful commands:"
echo "  - View logs: docker-compose -f docker-compose.scale.yml logs -f"
echo "  - Stop services: docker-compose -f docker-compose.scale.yml down"
echo "  - Rebuild: docker-compose -f docker-compose.scale.yml build --no-cache"
echo ""
echo "⏳ Waiting for services to be ready..."
sleep 5

# Check if services are running
if docker-compose -f docker-compose.scale.yml ps | grep -q "Up"; then
    echo "✅ Services are running successfully!"
else
    echo "❌ Some services failed to start. Check logs with:"
    echo "   docker-compose -f docker-compose.scale.yml logs"
fi
