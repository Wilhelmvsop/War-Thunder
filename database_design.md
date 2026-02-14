# War Thunder Database Detailed Design Document

## 1. Database Overview

This database manages various data for War Thunder game, primarily including vehicles, weapons, nations, tech trees, and other core data.

## 2. Entity-Relationship (ER) Diagram Description

### 2.1 Core Entities

#### Nations
Nations/factions in the game
- Primary Key: nation_id
- Attributes: nation name, flag icon, abbreviation

#### Vehicle_Types
Main classification of vehicles
- Primary Key: type_id
- Attributes: type name (Ground Vehicles/Air Vehicles/Naval Vehicles)

#### Vehicle_Subtypes
Detailed classification of vehicles
- Primary Key: subtype_id
- Foreign Key: type_id (references Vehicle_Types)
- Attributes: subtype name (light tank, medium tank, fighter, bomber, etc.)

#### Vehicles
All vehicles in the game
- Primary Key: vehicle_id
- Foreign Keys: nation_id, subtype_id
- Attributes:
  - Vehicle name
  - Internal designation
  - BR (Battle Rating)
  - Repair cost
  - RP research points required
  - Purchase price (SL)
  - GE price (if premium vehicle)
  - Is premium vehicle
  - Is event vehicle
  - Year introduced

#### Weapons
Various weapon systems
- Primary Key: weapon_id
- Attributes:
  - Weapon name
  - Weapon type (main gun, machine gun, cannon, missile, etc.)
  - Caliber
  - Penetration/damage
  - Fire rate
  - Ammo capacity

#### Vehicle_Weapons
Weapons equipped on vehicles
- Primary Key: vehicle_weapon_id
- Foreign Keys: vehicle_id, weapon_id
- Attributes:
  - Weapon position
  - Ammo count
  - Is primary weapon

#### Armor_Data
Armor information for vehicles (mainly for ground and naval vehicles)
- Primary Key: armor_id
- Foreign Key: vehicle_id
- Attributes:
  - Front armor thickness
  - Side armor thickness
  - Rear armor thickness
  - Top armor thickness
  - Turret armor
  - Armor type (homogeneous, composite, etc.)

#### Performance_Data
Performance parameters of vehicles
- Primary Key: performance_id
- Foreign Key: vehicle_id
- Attributes:
  - Maximum speed
  - Maximum climb rate (aircraft)
  - Turn speed
  - Engine horsepower
  - Weight
  - Power-to-weight ratio
  - Maximum range

#### Tech_Tree
Research prerequisite relationships between vehicles
- Primary Key: tech_tree_id
- Foreign Keys: vehicle_id (current vehicle), prerequisite_vehicle_id (prerequisite vehicle)
- Attributes:
  - Rank level (Rank I-VIII)
  - Position order

## 3. Relationship Description

### 3.1 One-to-Many Relationships
- Nations → Vehicles (one nation has multiple vehicles)
- Vehicle_Types → Vehicle_Subtypes (one type has multiple subtypes)
- Vehicle_Subtypes → Vehicles (one subtype has multiple vehicles)
- Vehicles → Armor_Data (one vehicle has one set of armor data)
- Vehicles → Performance_Data (one vehicle has one set of performance data)

### 3.2 Many-to-Many Relationships
- Vehicles ↔ Weapons (through Vehicle_Weapons junction table)
  - One vehicle can have multiple weapons
  - The same weapon can be equipped on multiple vehicles

### 3.3 Self-Referencing Relationships
- Tech_Tree (prerequisite research relationships between vehicles)

## 4. Data Integrity Constraints

### 4.1 Primary Key Constraints
Each table has a unique primary key identifier

### 4.2 Foreign Key Constraints
- Vehicles must belong to a nation
- Vehicles must belong to a subtype
- Subtypes must belong to a type
- Armor and performance data must reference existing vehicles

### 4.3 Check Constraints
- BR must be between 1.0 and 13.0
- Repair costs and prices must be non-negative
- Armor thickness must be non-negative
- Speed, horsepower and other performance data must be positive

### 4.4 Unique Constraints
- Nation codes must be unique
- Vehicle internal names must be unique

## 5. Index Design

### 5.1 Primary Query Requirements
- Query vehicles by nation
- Query vehicles by BR range
- Query vehicles by type/subtype
- Query weapon configurations of vehicles
- Query tech tree prerequisite relationships

### 5.2 Recommended Indexes
```sql
-- Vehicle table indexes
INDEX idx_vehicle_nation (nation_id)
INDEX idx_vehicle_br (battle_rating)
INDEX idx_vehicle_subtype (subtype_id)
INDEX idx_vehicle_name (vehicle_name)

-- Weapon association table indexes
INDEX idx_vw_vehicle (vehicle_id)
INDEX idx_vw_weapon (weapon_id)

-- Tech tree indexes
INDEX idx_tech_vehicle (vehicle_id)
INDEX idx_tech_prerequisite (prerequisite_vehicle_id)
```

## 6. Extensibility Considerations

### 6.1 Possible Future Tables
- **Players** - Player account information
- **Player_Vehicles** - Vehicles owned by players and research progress
- **Modifications** - Available modification modules for vehicles
- **Vehicle_Modifications** - Vehicle modification associations
- **Ammunition** - Detailed ammunition types
- **Crew_Skills** - Crew skills
- **Battles** - Battle records
- **Statistics** - Vehicle win rates, kill rates, etc.

### 6.2 Data Version Management
Recommended to add:
- created_at (creation time)
- updated_at (update time)
- game_version (game version number)

To track data change history.

## 7. Query Example Scenarios

### 7.1 Common Queries
1. Query all BR 5.7 tanks of a specific nation
2. Query all vehicles equipped with a specific weapon
3. Query top 10 vehicles with highest repair costs
4. Query complete tech tree path for a vehicle
5. Query fastest aircraft within a BR range

### 7.2 Statistical Analysis
1. Count vehicles by nation
2. Distribution of vehicles by BR
3. Analyze average repair costs by nation
4. Weapon usage frequency statistics
