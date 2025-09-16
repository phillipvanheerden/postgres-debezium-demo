# PostgreSQL CDC Demo with Kafka and Debezium

This demo shows Change Data Capture (CDC) from PostgreSQL to Kafka using Debezium with pgoutput plugin.

## Components

- **PostgreSQL** - Database with `actions` table and logical replication enabled
- **Kafka** - Message broker with KRaft mode
- **Debezium** - CDC connector using pgoutput plugin
- **RedPanda Console** - Kafka UI

## Quick Start

```bash
./setup.sh
```

## Access

- RedPanda Console: http://localhost:8080
- PostgreSQL: `localhost:5432` (testdb/postgres/postgres)
- Debezium API: http://localhost:8083

## Test CDC

Connect to PostgreSQL and modify data:
```sql
docker-compose exec postgres psql -U postgres -d testdb

INSERT INTO actions (action_type, description) VALUES ('TEST', 'CDC test');
UPDATE actions SET description = 'Updated via CDC' WHERE id = 1;
DELETE FROM actions WHERE id = 2;
```

View changes in RedPanda Console at the `postgres.public.actions` topic.

## Manual Setup

If not using the setup script:

1. Start services: `docker-compose up -d`
2. Wait 30 seconds for services to initialize
3. Create table: `docker-compose exec -T postgres psql -U postgres -d testdb < init.sql`
4. Create topic: `docker-compose exec kafka kafka-topics.sh --create --topic actions --bootstrap-server kafka:9092`
5. Add connector: `curl -X POST -H "Content-Type: application/json" --data @connector.json http://localhost:8083/connectors`

## Cleanup

```bash
docker-compose down -v
```

## Notes

- Uses PostgreSQL's built-in `pgoutput` plugin for logical replication
- Kafka configured with proper Docker networking for inter-service communication
- PostgreSQL runs with `wal_level=logical` for CDC support
