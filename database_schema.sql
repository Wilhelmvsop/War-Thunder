-- War Thunder Database Schema Design
-- Database Version: 1.0
-- Created: 2026-02-14

-- Set character encoding
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- 1. Nations/Factions Table
-- ============================================
DROP TABLE IF EXISTS Nations;
CREATE TABLE Nations (
    nation_id INT AUTO_INCREMENT PRIMARY KEY,
    nation_name VARCHAR(100) NOT NULL COMMENT 'Nation name',
    nation_code VARCHAR(10) NOT NULL UNIQUE COMMENT 'Nation code (e.g., USA, USSR, GER)',
    flag_icon VARCHAR(255) COMMENT 'Flag icon path',
    description TEXT COMMENT 'Nation description',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Nations/Factions table';

-- ============================================
-- 2. Vehicle Types Table (Main Classification)
-- ============================================
DROP TABLE IF EXISTS Vehicle_Types;
CREATE TABLE Vehicle_Types (
    type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE COMMENT 'Type name',
    type_code VARCHAR(20) NOT NULL UNIQUE COMMENT 'Type code (GROUND, AIR, NAVAL)',
    description TEXT COMMENT 'Type description',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Vehicle main types table';

-- ============================================
-- 3. Vehicle Subtypes Table (Detailed Classification)
-- ============================================
DROP TABLE IF EXISTS Vehicle_Subtypes;
CREATE TABLE Vehicle_Subtypes (
    subtype_id INT AUTO_INCREMENT PRIMARY KEY,
    type_id INT NOT NULL COMMENT 'Parent type ID',
    subtype_name VARCHAR(50) NOT NULL COMMENT 'Subtype name',
    subtype_code VARCHAR(30) NOT NULL COMMENT 'Subtype code',
    description TEXT COMMENT 'Subtype description',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (type_id) REFERENCES Vehicle_Types(type_id) ON DELETE CASCADE,
    UNIQUE KEY uk_type_code (type_id, subtype_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Vehicle subtypes table';

-- ============================================
-- 4. Vehicles Main Table
-- ============================================
DROP TABLE IF EXISTS Vehicles;
CREATE TABLE Vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_name VARCHAR(200) NOT NULL COMMENT 'Vehicle name',
    internal_name VARCHAR(100) UNIQUE COMMENT 'Internal designation',
    nation_id INT NOT NULL COMMENT 'Nation ID',
    subtype_id INT NOT NULL COMMENT 'Vehicle subtype',
    
    -- BR and Rank
    battle_rating DECIMAL(3,1) NOT NULL COMMENT 'Battle rating (1.0-13.0)',
    rank_level VARCHAR(10) COMMENT 'Rank level (I-VIII)',
    
    -- Economy related
    repair_cost_ab INT DEFAULT 0 COMMENT 'AB mode repair cost (SL)',
    repair_cost_rb INT DEFAULT 0 COMMENT 'RB mode repair cost (SL)',
    repair_cost_sb INT DEFAULT 0 COMMENT 'SB mode repair cost (SL)',
    research_points INT DEFAULT 0 COMMENT 'Research points required',
    purchase_cost_sl INT DEFAULT 0 COMMENT 'Purchase price (Silver Lions)',
    purchase_cost_ge INT DEFAULT 0 COMMENT 'Purchase price (Golden Eagles)',
    
    -- Vehicle attributes
    is_premium BOOLEAN DEFAULT FALSE COMMENT 'Is premium vehicle',
    is_gift BOOLEAN DEFAULT FALSE COMMENT 'Is gift vehicle',
    is_event BOOLEAN DEFAULT FALSE COMMENT 'Is event vehicle',
    is_squadron BOOLEAN DEFAULT FALSE COMMENT 'Is squadron vehicle',
    
    -- Historical information
    year_introduced INT COMMENT 'Year introduced',
    manufacturer VARCHAR(100) COMMENT 'Manufacturer',
    
    -- Images and description
    image_url VARCHAR(255) COMMENT 'Vehicle image URL',
    description TEXT COMMENT 'Vehicle description',
    
    -- Metadata
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    game_version VARCHAR(20) COMMENT 'Game version',
    
    FOREIGN KEY (nation_id) REFERENCES Nations(nation_id) ON DELETE CASCADE,
    FOREIGN KEY (subtype_id) REFERENCES Vehicle_Subtypes(subtype_id) ON DELETE CASCADE,
    
    CHECK (battle_rating >= 1.0 AND battle_rating <= 13.0),
    CHECK (repair_cost_ab >= 0),
    CHECK (repair_cost_rb >= 0),
    CHECK (repair_cost_sb >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Vehicles main table';

-- ============================================
-- 5. Weapons Table
-- ============================================
DROP TABLE IF EXISTS Weapons;
CREATE TABLE Weapons (
    weapon_id INT AUTO_INCREMENT PRIMARY KEY,
    weapon_name VARCHAR(200) NOT NULL COMMENT 'Weapon name',
    weapon_type VARCHAR(50) NOT NULL COMMENT 'Weapon type (CANNON, MG, MISSILE, BOMB, etc.)',
    
    -- Weapon parameters
    caliber DECIMAL(6,2) COMMENT 'Caliber (mm)',
    penetration INT COMMENT 'Penetration (mm, @0m)',
    damage INT COMMENT 'Damage value',
    fire_rate INT COMMENT 'Fire rate (rounds/min)',
    muzzle_velocity INT COMMENT 'Muzzle velocity (m/s)',
    ammo_capacity INT COMMENT 'Ammo capacity',
    
    -- Missile parameters
    max_range INT COMMENT 'Maximum range (m)',
    guidance_type VARCHAR(50) COMMENT 'Guidance type',
    
    description TEXT COMMENT 'Weapon description',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Weapons table';

-- ============================================
-- 6. Vehicle-Weapons Junction Table
-- ============================================
DROP TABLE IF EXISTS Vehicle_Weapons;
CREATE TABLE Vehicle_Weapons (
    vehicle_weapon_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL COMMENT 'Vehicle ID',
    weapon_id INT NOT NULL COMMENT 'Weapon ID',
    
    weapon_position VARCHAR(50) COMMENT 'Weapon position (main gun, secondary gun, bow MG, etc.)',
    weapon_count INT DEFAULT 1 COMMENT 'Number of weapons',
    ammo_count INT COMMENT 'Ammo count',
    is_primary BOOLEAN DEFAULT FALSE COMMENT 'Is primary weapon',
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id) ON DELETE CASCADE,
    FOREIGN KEY (weapon_id) REFERENCES Weapons(weapon_id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_vehicle_weapon_pos (vehicle_id, weapon_id, weapon_position)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Vehicle-weapons junction table';

-- ============================================
-- 7. Armor Data Table
-- ============================================
DROP TABLE IF EXISTS Armor_Data;
CREATE TABLE Armor_Data (
    armor_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL UNIQUE COMMENT 'Vehicle ID',
    
    -- Hull armor (mm)
    hull_front_upper INT COMMENT 'Hull front upper armor',
    hull_front_lower INT COMMENT 'Hull front lower armor',
    hull_side INT COMMENT 'Hull side armor',
    hull_rear INT COMMENT 'Hull rear armor',
    hull_top INT COMMENT 'Hull top armor',
    hull_bottom INT COMMENT 'Hull bottom armor',
    
    -- Turret armor (mm)
    turret_front INT COMMENT 'Turret front armor',
    turret_side INT COMMENT 'Turret side armor',
    turret_rear INT COMMENT 'Turret rear armor',
    turret_top INT COMMENT 'Turret top armor',
    
    -- Armor type
    armor_type VARCHAR(50) COMMENT 'Armor type (homogeneous, composite, reactive, etc.)',
    has_era BOOLEAN DEFAULT FALSE COMMENT 'Has explosive reactive armor',
    has_composite BOOLEAN DEFAULT FALSE COMMENT 'Has composite armor',
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Armor data table';

-- ============================================
-- 8. Performance Data Table
-- ============================================
DROP TABLE IF EXISTS Performance_Data;
CREATE TABLE Performance_Data (
    performance_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL UNIQUE COMMENT 'Vehicle ID',
    
    -- General performance
    max_speed_forward INT COMMENT 'Maximum forward speed (km/h)',
    max_speed_reverse INT COMMENT 'Maximum reverse speed (km/h)',
    engine_power INT COMMENT 'Engine power (horsepower)',
    weight DECIMAL(8,2) COMMENT 'Weight (tons)',
    power_to_weight_ratio DECIMAL(6,2) COMMENT 'Power-to-weight ratio',
    
    -- Mobility
    turn_time DECIMAL(5,2) COMMENT 'Turn time (seconds)',
    hull_traverse_speed INT COMMENT 'Hull traverse speed (deg/s)',
    turret_traverse_speed INT COMMENT 'Turret traverse speed (deg/s)',
    
    -- Flight performance (for aircraft)
    max_altitude INT COMMENT 'Maximum altitude (m)',
    climb_rate DECIMAL(6,2) COMMENT 'Climb rate (m/s)',
    turn_time_air DECIMAL(5,2) COMMENT 'Turn time (seconds)',
    wing_rip_speed INT COMMENT 'Wing rip speed (km/h)',
    
    -- Other
    crew_count INT COMMENT 'Crew count',
    max_range INT COMMENT 'Maximum range (km)',
    fuel_capacity INT COMMENT 'Fuel capacity (L)',
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Performance data table';

-- ============================================
-- 9. Tech Tree Table
-- ============================================
DROP TABLE IF EXISTS Tech_Tree;
CREATE TABLE Tech_Tree (
    tech_tree_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL COMMENT 'Current vehicle ID',
    prerequisite_vehicle_id INT COMMENT 'Prerequisite vehicle ID (NULL for starting vehicles)',
    
    rank_level VARCHAR(10) NOT NULL COMMENT 'Tech tree rank level (I-VIII)',
    position_order INT COMMENT 'Position order within rank',
    folder_group VARCHAR(50) COMMENT 'Folder group (if any)',
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id) ON DELETE CASCADE,
    FOREIGN KEY (prerequisite_vehicle_id) REFERENCES Vehicles(vehicle_id) ON DELETE SET NULL,
    
    UNIQUE KEY uk_vehicle_rank (vehicle_id, rank_level)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Tech tree relationships table';

-- ============================================
-- Create Indexes
-- ============================================

-- Vehicles table indexes
CREATE INDEX idx_vehicle_nation ON Vehicles(nation_id);
CREATE INDEX idx_vehicle_subtype ON Vehicles(subtype_id);
CREATE INDEX idx_vehicle_br ON Vehicles(battle_rating);
CREATE INDEX idx_vehicle_rank ON Vehicles(rank_level);
CREATE INDEX idx_vehicle_name ON Vehicles(vehicle_name);
CREATE INDEX idx_vehicle_premium ON Vehicles(is_premium);

-- Vehicle_Weapons table indexes
CREATE INDEX idx_vw_vehicle ON Vehicle_Weapons(vehicle_id);
CREATE INDEX idx_vw_weapon ON Vehicle_Weapons(weapon_id);

-- Tech_Tree table indexes
CREATE INDEX idx_tech_vehicle ON Tech_Tree(vehicle_id);
CREATE INDEX idx_tech_prerequisite ON Tech_Tree(prerequisite_vehicle_id);
CREATE INDEX idx_tech_rank ON Tech_Tree(rank_level);

-- Weapons table indexes
CREATE INDEX idx_weapon_type ON Weapons(weapon_type);
CREATE INDEX idx_weapon_name ON Weapons(weapon_name);

SET FOREIGN_KEY_CHECKS = 1;
