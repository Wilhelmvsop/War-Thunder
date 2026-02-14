# War Thunder Database Design

A comprehensive database system for managing War Thunder game data.

## Project Structure

- `database_schema.sql` - Database table schema definitions
- `sample_data.sql` - Sample data
- `database_design.md` - Detailed database design documentation
- `queries/` - Common SQL query scripts

## Core Database Modules

### 1. Nation/Faction System
Manages all nations in the game (USA, USSR, Germany, etc.)

### 2. Vehicle System
- Basic vehicle information (name, model, BR, etc.)
- Vehicle types (tanks, aircraft, ships)
- Vehicle subtypes (light tanks, heavy tanks, fighters, bombers, etc.)

### 3. Weapon System
- Main guns/cannons
- Machine guns
- Missiles
- Bombs/rockets

### 4. Performance Data
- Armor data
- Mobility data
- Firepower data

### 5. Tech Tree System
Research relationships between vehicles

## Quick Start

1. Create database:
```sql
CREATE DATABASE war_thunder CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE war_thunder;
```

2. Import table structure:
```bash
mysql -u root -p war_thunder < database_schema.sql
```

3. Import sample data:
```bash
mysql -u root -p war_thunder < sample_data.sql
```

## Tech Stack

- Database: MySQL 8.0+ / PostgreSQL 12+
- UTF-8 encoding support (for multiple languages)

## Future Extensions

- Player data management
- Battle statistics
- Economy system (SL and GE)
- Vehicle modifications and modules system
