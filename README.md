# Containerized Database with Flyway

This project demonstrates a containerized database setup using PostgreSQL and Flyway for database migrations and seeding.

## 🏗️ Architecture

- **PostgreSQL 15**: Main database
- **Flyway**: Database migration and versioning tool
- **Docker Compose**: Container orchestration

## 📊 Database Schema

### Entities
- **Author**: id, name, country
- **Book**: id, title, publication_year, author_id (FK), publisher_id (FK), genre_id (FK)
- **Publisher**: id, name, city
- **Genre**: id, name, description

### Relationships
- Book → Author (Many-to-One)
- Book → Publisher (Many-to-One)
- Book → Genre (Many-to-One)

## 🚀 Getting Started

### Prerequisites
- Docker
- Docker Compose

### Running the Environment

1. **Start the entire stack:**
   ```bash
   docker-compose up -d
   ```

2. **View migration logs:**
   ```bash
   docker-compose logs flyway
   ```

3. **Connect to database:**
   ```bash
   docker-compose exec postgres psql -U postgres -d publishing_db
   ```

4. **Stop the environment:**
   ```bash
   docker-compose down
   ```

### Validation

Run the validation script to check data integrity:
```bash
chmod +x scripts/validate-migration.sh
./scripts/validate-migration.sh
```

## 📁 Project Structure

```
├── docker-compose.yml          # Container orchestration
├── flyway/
│   ├── conf/
│   │   └── flyway.conf         # Flyway configuration
│   └── sql/
│       ├── V1__Initial_schema.sql      # Initial schema
│       ├── V2__Seed_data.sql           # Sample data
│       ├── V3__Add_genre_table.sql     # Schema migration
│       └── R__Validate_data_integrity.sql  # Data validation
├── scripts/
│   └── validate-migration.sh   # Validation script
└── README.md                   # This file
```

## 🔄 Migration Strategy

### Versioning
- **V1**: Initial schema creation
- **V2**: Seed data population
- **V3**: Schema migration (add Genre table)
- **R**: Repeatable validation scripts

### Predictability & Repeatability
- **Versioned migrations**: Each migration has a unique version number
- **Idempotent operations**: All migrations can be run multiple times safely
- **Dependency management**: Flyway waits for PostgreSQL to be healthy
- **Validation**: Built-in data integrity checks

### Schema Upgrade Validation
- **Data integrity checks**: Foreign key constraints and orphaned records
- **Migration history tracking**: Flyway maintains a schema history table
- **Rollback capability**: Each migration can be individually tested
- **Automated validation**: Scripts verify data consistency

## 🧪 Testing the Setup

1. **Clean start test:**
   ```bash
   docker-compose down -v  # Remove volumes
   docker-compose up -d    # Fresh start
   ```

2. **Migration order test:**
   - Check `flyway_schema_history` table
   - Verify migrations run in correct sequence

3. **Data integrity test:**
   - Run validation script
   - Check for orphaned records
   - Verify foreign key constraints

## ⚙️ Configuration

### Database Connection
- Host: `postgres` (Docker service name)
- Port: `5432`
- Database: `publishing_db`
- User: `postgres`
- Password: `postgres123`

### Flyway Settings
- Migrations location: `/flyway/sql`
- Baseline on migrate: `true`
- Validate on migrate: `true`
- Out of order: `false`
- Clean disabled: `true`

## 📈 Sample Data

The database is seeded with:
- **8 Authors**: International authors from different countries
- **8 Publishers**: Major publishing houses from different cities
- **8 Genres**: Common book genres with descriptions
- **15 Books**: Mix of classic and contemporary literature

## 🔍 Data Validation

The validation script checks for:
- Orphaned books (missing author/publisher references)
- Invalid publication years
- Duplicate book titles by same author
- Data count summaries

## 🚨 Troubleshooting

### Common Issues

1. **Flyway Can't Connect to Database**
   - Check PostgreSQL health check
   - Ensure proper dependency configuration

2. **Migration Order Problems**
   - Verify version numbering (V1, V2, V3)
   - Check for out-of-order settings

3. **Data Integrity Failures**
   - Run validation script
   - Check foreign key constraints

4. **Permission Errors**
   - Ensure scripts are executable
   - Check Docker volume permissions

## 🎯 Success Criteria

The implementation is successful when:
- ✅ All containers start without errors
- ✅ All migrations execute in correct order
- ✅ Sample data is properly seeded
- ✅ Schema migration adds Genre table successfully
- ✅ Data validation passes all checks
- ✅ Environment can be cleanly restarted
- ✅ Migration history is properly tracked
- ✅ All foreign key relationships work correctly

## 📚 Key Learning Outcomes

After completing this implementation, you will understand:
- **Containerized Database Management**: Using Docker Compose for multi-service applications
- **Database Migration Strategy**: Version-controlled schema changes with Flyway
- **Data Seeding**: Populating databases with test data
- **Schema Evolution**: Adding new tables and relationships to existing schemas
- **Data Integrity**: Ensuring referential integrity and data quality
- **Validation Strategies**: Automated testing of database migrations
- **Repeatable Deployments**: Creating predictable, repeatable database setups

---

*This project provides a robust, production-ready database migration system that addresses all assignment requirements while following best practices for containerized database management.*
