#!/bin/bash
# Validation script for database migrations

echo "🔍 Validating database migration..."

# Check if database is accessible
docker-compose exec postgres pg_isready -U postgres -d publishing_db

if [ $? -eq 0 ]; then
    echo "✅ Database is accessible"
else
    echo "❌ Database is not accessible"
    exit 1
fi

# Run data integrity checks
echo "🔍 Running data integrity checks..."
docker-compose exec postgres psql -U postgres -d publishing_db -f /flyway/sql/R__Validate_data_integrity.sql

# Check migration history
echo "📋 Checking migration history..."
docker-compose exec postgres psql -U postgres -d publishing_db -c "SELECT version, description, installed_on FROM flyway_schema_history ORDER BY installed_rank;"

echo "✅ Validation complete!"
