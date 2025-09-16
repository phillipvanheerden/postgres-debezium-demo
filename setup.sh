#!/bin/bash

echo "Starting services..."
docker-compose up -d

echo "Waiting for services to be ready..."
sleep 30

echo "Creating actions table..."
docker-compose exec -T postgres psql -U postgres -d testdb < init.sql

echo "Creating Kafka topic..."
docker-compose exec kafka kafka-topics.sh --create --topic actions --bootstrap-server kafka:9092 --partitions 3 --replication-factor 1

echo "Setting up Debezium connector..."
curl -X POST -H "Content-Type: application/json" --data @connector.json http://localhost:8083/connectors

echo "Setup complete!"
echo "RedPanda Console: http://localhost:8080"
echo "Debezium Connect: http://localhost:8083"
