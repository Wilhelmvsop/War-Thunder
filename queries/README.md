# SQL Query Examples

This directory contains example SQL queries for the War Thunder database.

## Query Files

### 01_basic_queries.sql
Basic queries for everyday database operations:
- Get vehicles by nation
- Filter by BR range
- Find premium vehicles
- Count vehicles by nation
- Join vehicles with weapons and armor data
- Simple aggregations

### 02_advanced_queries.sql
Advanced queries for complex data analysis:
- Complete vehicle information with all joins
- Tech tree path traversal (recursive queries)
- Vehicle comparisons at same BR
- Average stats by nation and BR
- Weapon usage analysis
- Power-to-weight ratio rankings
- Composite armor filtering

### 03_statistics_queries.sql
Statistical analysis queries:
- Overall database statistics
- Vehicle distribution analysis
- Repair cost analysis
- BR density analysis
- Nation coverage by rank
- Weapon caliber distribution
- Performance comparisons
- Research points progression
- Premium vs Regular comparison
- Age distribution of vehicles

## Usage

To run these queries:

1. Ensure the database is set up with `database_schema.sql`
2. Load sample data with `sample_data.sql`
3. Execute queries individually or as needed

### MySQL Example:
```bash
mysql -u root -p war_thunder < queries/01_basic_queries.sql
```

### PostgreSQL Example:
```bash
psql -U postgres -d war_thunder -f queries/01_basic_queries.sql
```

## Tips

- Modify `WHERE` clauses to filter for specific data
- Adjust `LIMIT` values to control result set size
- Use `EXPLAIN` before queries to analyze performance
- Add indexes if queries are slow on large datasets

## Notes

- Recursive queries (tech tree paths) require MySQL 8.0+ or PostgreSQL 9.1+
- Some statistical functions like `STDDEV` may vary between databases
- Always test queries on a copy of production data first
