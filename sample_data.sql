-- War Thunder Sample Data
-- Contains basic nation, type, and sample vehicle data

SET NAMES utf8mb4;

-- ============================================
-- 1. Insert Nations Data
-- ============================================
INSERT INTO Nations (nation_name, nation_code, description) VALUES
('USA', 'USA', 'USA has powerful air force and diverse ground vehicles'),
('USSR/Russia', 'USSR', 'Soviet vehicles are known for powerful firepower and heavy armor'),
('Germany', 'GER', 'German vehicles are renowned for precision and engineering quality'),
('Britain', 'UK', 'British vehicles emphasize mobility and tactical flexibility'),
('Japan', 'JPN', 'Japanese vehicles are light and agile but have thin armor'),
('China', 'CHN', 'Chinese tech tree includes vehicles from multiple nations and domestic developments'),
('Italy', 'ITA', 'Italian vehicles excel in speed and agility'),
('France', 'FR', 'French vehicles feature unique and innovative designs'),
('Sweden', 'SWE', 'Swedish vehicles focus on survivability and fire control systems'),
('Israel', 'ISR', 'Israeli vehicles are combat-proven with improvements and upgrades');

-- ============================================
-- 2. Insert Vehicle Types
-- ============================================
INSERT INTO Vehicle_Types (type_name, type_code, description) VALUES
('Ground Vehicles', 'GROUND', 'Tanks, self-propelled guns, anti-aircraft vehicles, and other ground combat vehicles'),
('Air Vehicles', 'AIR', 'Fighters, bombers, attackers, and other aircraft'),
('Naval Vehicles', 'NAVAL', 'Destroyers, cruisers, battleships, torpedo boats, and other naval vessels');

-- ============================================
-- 3. Insert Vehicle Subtypes
-- ============================================
-- Ground vehicle subtypes
INSERT INTO Vehicle_Subtypes (type_id, subtype_name, subtype_code, description) VALUES
(1, 'Light Tank', 'LIGHT_TANK', 'Fast speed, thin armor, suitable for reconnaissance'),
(1, 'Medium Tank', 'MEDIUM_TANK', 'Balanced armor and firepower'),
(1, 'Heavy Tank', 'HEAVY_TANK', 'Heavy armor, powerful firepower but poor mobility'),
(1, 'Main Battle Tank', 'MBT', 'Modern MBTs with excellent overall performance'),
(1, 'Tank Destroyer', 'TD', 'Vehicle specialized in anti-tank combat'),
(1, 'Self-Propelled AA', 'SPAA', 'Anti-aircraft vehicle'),
(1, 'Self-Propelled Gun', 'SPG', 'Indirect fire support');

-- Air vehicle subtypes
INSERT INTO Vehicle_Subtypes (type_id, subtype_name, subtype_code, description) VALUES
(2, 'Fighter', 'FIGHTER', 'Air combat and air superiority'),
(2, 'Heavy Fighter', 'HEAVY_FIGHTER', 'Twin-engine fighter'),
(2, 'Attacker', 'ATTACKER', 'Primarily ground attack'),
(2, 'Bomber', 'BOMBER', 'Strategic/tactical bombing'),
(2, 'Dive Bomber', 'DIVE_BOMBER', 'Precision dive bombing'),
(2, 'Torpedo Bomber', 'TORPEDO_BOMBER', 'Bomber carrying torpedoes'),
(2, 'Jet Fighter', 'JET_FIGHTER', 'Jet-powered fighter');

-- Naval vehicle subtypes
INSERT INTO Vehicle_Subtypes (type_id, subtype_name, subtype_code, description) VALUES
(3, 'Motor Torpedo Boat', 'PT_BOAT', 'Small fast attack craft'),
(3, 'Gunboat', 'GUNBOAT', 'Small vessel equipped with guns'),
(3, 'Frigate', 'FRIGATE', 'Escort and anti-submarine'),
(3, 'Destroyer', 'DESTROYER', 'Multi-purpose warship'),
(3, 'Light Cruiser', 'LIGHT_CRUISER', 'Light cruiser'),
(3, 'Heavy Cruiser', 'HEAVY_CRUISER', 'Heavy cruiser'),
(3, 'Battleship', 'BATTLESHIP', 'Capital battleship');

-- ============================================
-- 4. Insert Sample Weapon Data
-- ============================================
INSERT INTO Weapons (weapon_name, weapon_type, caliber, penetration, fire_rate, muzzle_velocity) VALUES
-- Tank guns
('75mm M3', 'CANNON', 75.0, 104, 20, 619),
('76.2mm F-34', 'CANNON', 76.2, 98, 12, 662),
('75mm KwK 40', 'CANNON', 75.0, 143, 14, 770),
('88mm KwK 36', 'CANNON', 88.0, 165, 10, 773),
('105mm L7A3', 'CANNON', 105.0, 303, 10, 1478),
('125mm 2A46', 'CANNON', 125.0, 479, 8, 1750),

-- Machine guns
('12.7mm M2 Browning', 'MG', 12.7, 26, 575, 887),
('7.62mm PKT', 'MG', 7.62, 10, 700, 855),

-- Aircraft cannons
('20mm MG151', 'CANNON', 20.0, 36, 740, 800),
('37mm M4', 'CANNON', 37.0, 58, 150, 610),
('23mm GSh-23', 'CANNON', 23.0, 32, 3400, 715);

-- ============================================
-- 5. Insert Sample Vehicle Data
-- ============================================

-- USA vehicles
INSERT INTO Vehicles (vehicle_name, internal_name, nation_id, subtype_id, battle_rating, rank_level, 
    repair_cost_rb, research_points, purchase_cost_sl, is_premium, year_introduced, manufacturer) VALUES
('M4 Sherman', 'us_m4_sherman', 1, 2, 3.7, 'II', 1240, 16000, 44000, FALSE, 1942, 'Chrysler'),
('M4A3E2 Jumbo', 'us_m4a3e2_sherman_jumbo', 1, 3, 5.3, 'III', 2480, 54000, 150000, FALSE, 1944, 'Fisher'),
('M18 Hellcat', 'us_m18_hellcat', 1, 5, 5.7, 'III', 3120, 61000, 180000, FALSE, 1943, 'Buick'),
('M1 Abrams', 'us_m1_abrams', 1, 4, 10.7, 'VII', 9800, 390000, 1020000, FALSE, 1980, 'General Dynamics'),

-- USSR vehicles
('T-34 (1942)', 'ussr_t_34_1942', 2, 2, 3.7, 'II', 1140, 17000, 48000, FALSE, 1942, 'Uralvagonzavod'),
('T-34-85', 'ussr_t_34_85_d_5t', 2, 2, 5.3, 'III', 2680, 58000, 160000, FALSE, 1944, 'Uralvagonzavod'),
('IS-2', 'ussr_is_2_1943', 2, 3, 6.3, 'IV', 4520, 82000, 220000, FALSE, 1943, 'ChKZ'),
('T-72B3', 'ussr_t_72b3', 2, 4, 10.3, 'VII', 8900, 380000, 990000, FALSE, 2011, 'Uralvagonzavod'),

-- German vehicles
('Pz.IV F2', 'germ_pzkpfw_IV_ausf_F2', 3, 2, 3.3, 'II', 1380, 14000, 40000, FALSE, 1942, 'Krupp'),
('Tiger E', 'germ_pzkpfw_VI_ausf_e_tiger', 3, 3, 5.7, 'III', 3920, 68000, 190000, FALSE, 1943, 'Henschel'),
('Panther D', 'germ_pzkpfw_V_ausf_d_panther', 3, 2, 5.7, 'III', 4210, 72000, 195000, FALSE, 1943, 'MAN'),
('Leopard 2A5', 'germ_leopard_2a5', 3, 4, 11.0, 'VII', 11200, 400000, 1050000, FALSE, 1995, 'Krauss-Maffei');

-- Insert aircraft examples
INSERT INTO Vehicles (vehicle_name, internal_name, nation_id, subtype_id, battle_rating, rank_level,
    repair_cost_rb, research_points, purchase_cost_sl, is_premium, year_introduced, manufacturer) VALUES
('P-51D-5 Mustang', 'us_p51d5', 1, 8, 4.7, 'III', 8920, 55000, 150000, FALSE, 1944, 'North American'),
('F-86F-2 Sabre', 'us_f86f2', 1, 14, 8.7, 'V', 16800, 190000, 510000, FALSE, 1952, 'North American'),
('Yak-3', 'ussr_yak_3', 2, 8, 4.3, 'III', 7200, 48000, 130000, FALSE, 1944, 'Yakovlev'),
('MiG-15bis', 'ussr_mig15bis', 2, 14, 8.7, 'V', 18400, 200000, 530000, FALSE, 1950, 'Mikoyan-Gurevich'),
('Bf 109 G-6', 'germ_bf109g6', 3, 8, 4.7, 'III', 9100, 52000, 145000, FALSE, 1943, 'Messerschmitt'),
('Me 262 A-1a', 'germ_me262a1a', 3, 14, 7.0, 'V', 12600, 130000, 340000, FALSE, 1944, 'Messerschmitt');

-- ============================================
-- 6. Insert Vehicle-Weapon Associations
-- ============================================
INSERT INTO Vehicle_Weapons (vehicle_id, weapon_id, weapon_position, weapon_count, ammo_count, is_primary) VALUES
-- M4 Sherman
(1, 1, 'Main gun', 1, 90, TRUE),
(1, 7, 'Bow MG', 1, 300, FALSE),

-- T-34 (1942)
(5, 2, 'Main gun', 1, 77, TRUE),
(5, 8, 'Coaxial MG', 1, 1890, FALSE),

-- Pz.IV F2
(9, 3, 'Main gun', 1, 87, TRUE),
(9, 8, 'Coaxial MG', 2, 2700, FALSE),

-- Tiger E
(10, 4, 'Main gun', 1, 92, TRUE),
(10, 8, 'Coaxial MG', 1, 4500, FALSE);

-- ============================================
-- 7. Insert Armor Data
-- ============================================
INSERT INTO Armor_Data (vehicle_id, hull_front_upper, hull_front_lower, hull_side, hull_rear, hull_top,
    turret_front, turret_side, turret_rear, turret_top, armor_type) VALUES
(1, 51, 51, 38, 38, 19, 76, 51, 51, 25, 'Homogeneous'),
(5, 45, 45, 45, 40, 20, 52, 52, 52, 20, 'Sloped armor'),
(9, 50, 50, 30, 20, 10, 50, 30, 30, 10, 'Homogeneous'),
(10, 100, 100, 80, 80, 26, 100, 80, 80, 26, 'Homogeneous'),
(4, 600, 600, 450, 40, 30, 600, 450, 40, 30, 'Composite'),
(12, 650, 650, 500, 50, 35, 650, 500, 50, 35, 'Composite');

-- ============================================
-- 8. Insert Performance Data
-- ============================================
INSERT INTO Performance_Data (vehicle_id, max_speed_forward, max_speed_reverse, engine_power, weight,
    power_to_weight_ratio, crew_count) VALUES
-- Tank performance
(1, 42, -10, 400, 30.3, 13.2, 5),
(5, 55, -8, 500, 32.0, 15.6, 4),
(9, 40, -10, 300, 23.6, 12.7, 5),
(10, 38, -8, 700, 57.0, 12.3, 5),
(4, 72, -40, 1500, 54.5, 27.5, 4),
(12, 68, -35, 1500, 44.5, 33.7, 3);

-- Aircraft performance
INSERT INTO Performance_Data (vehicle_id, max_speed_forward, engine_power, weight, crew_count,
    max_altitude, climb_rate, turn_time_air) VALUES
(13, 703, 1490, 4.2, 1, 12800, 17.3, 21.2),
(14, 1106, 2600, 9.2, 1, 15000, 45.7, 24.5),
(15, 646, 1290, 2.7, 1, 11200, 22.8, 18.5),
(16, 1076, 2700, 4.9, 1, 15000, 48.2, 23.1),
(17, 640, 1475, 3.4, 1, 11500, 20.3, 20.0),
(18, 870, 1960, 5.8, 1, 11500, 23.1, 26.8);

-- ============================================
-- 9. Insert Tech Tree Relationships (Examples)
-- ============================================
-- USA ground tech tree fragment
INSERT INTO Tech_Tree (vehicle_id, prerequisite_vehicle_id, rank_level, position_order) VALUES
(1, NULL, 'II', 1),          -- M4 Sherman is Rank II starting vehicle
(2, 1, 'III', 1),            -- Jumbo requires Sherman
(3, 1, 'III', 2),            -- Hellcat requires Sherman
(4, 2, 'VII', 1);            -- M1 Abrams (simplified example)

-- USSR ground tech tree fragment
INSERT INTO Tech_Tree (vehicle_id, prerequisite_vehicle_id, rank_level, position_order) VALUES
(5, NULL, 'II', 1),          -- T-34 (1942)
(6, 5, 'III', 1),            -- T-34-85
(7, 6, 'IV', 1),             -- IS-2
(8, 7, 'VII', 1);            -- T-72B3 (simplified example)

-- German ground tech tree fragment
INSERT INTO Tech_Tree (vehicle_id, prerequisite_vehicle_id, rank_level, position_order) VALUES
(9, NULL, 'II', 1),          -- Pz.IV F2
(10, 9, 'III', 1),           -- Tiger E
(11, 9, 'III', 2),           -- Panther D
(12, 10, 'VII', 1);          -- Leopard 2A5 (simplified example)
