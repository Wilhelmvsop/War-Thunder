-- ============================================
-- Advanced Queries for War Thunder Database
-- ============================================

-- Query 1: Get complete vehicle information (all related data)
SELECT 
    v.vehicle_name,
    n.nation_name,
    vs.subtype_name,
    v.battle_rating,
    v.rank_level,
    v.repair_cost_rb,
    ad.hull_front_upper,
    ad.turret_front,
    pd.max_speed_forward,
    pd.engine_power
FROM Vehicles v
LEFT JOIN Nations n ON v.nation_id = n.nation_id
LEFT JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
LEFT JOIN Armor_Data ad ON v.vehicle_id = ad.vehicle_id
LEFT JOIN Performance_Data pd ON v.vehicle_id = pd.vehicle_id
WHERE v.vehicle_name = 'M4 Sherman';

-- Query 2: Get tech tree path for a vehicle
WITH RECURSIVE tech_path AS (
    -- Base case: start with the target vehicle
    SELECT 
        tt.vehicle_id,
        tt.prerequisite_vehicle_id,
        v.vehicle_name,
        v.rank_level,
        1 as level
    FROM Tech_Tree tt
    JOIN Vehicles v ON tt.vehicle_id = v.vehicle_id
    WHERE v.vehicle_name = 'M1 Abrams'
    
    UNION ALL
    
    -- Recursive case: find prerequisite vehicles
    SELECT 
        tt.vehicle_id,
        tt.prerequisite_vehicle_id,
        v.vehicle_name,
        v.rank_level,
        tp.level + 1
    FROM Tech_Tree tt
    JOIN Vehicles v ON tt.vehicle_id = v.vehicle_id
    JOIN tech_path tp ON tt.vehicle_id = tp.prerequisite_vehicle_id
    WHERE tt.prerequisite_vehicle_id IS NOT NULL
)
SELECT 
    level,
    vehicle_name,
    rank_level
FROM tech_path
ORDER BY level DESC;

-- Query 3: Compare vehicles at the same BR
SELECT 
    v1.vehicle_name as vehicle_1,
    v2.vehicle_name as vehicle_2,
    v1.battle_rating,
    n1.nation_name as nation_1,
    n2.nation_name as nation_2,
    pd1.max_speed_forward as speed_1,
    pd2.max_speed_forward as speed_2,
    ad1.turret_front as armor_1,
    ad2.turret_front as armor_2
FROM Vehicles v1
JOIN Vehicles v2 ON v1.battle_rating = v2.battle_rating 
    AND v1.vehicle_id < v2.vehicle_id
JOIN Nations n1 ON v1.nation_id = n1.nation_id
JOIN Nations n2 ON v2.nation_id = n2.nation_id
LEFT JOIN Performance_Data pd1 ON v1.vehicle_id = pd1.vehicle_id
LEFT JOIN Performance_Data pd2 ON v2.vehicle_id = pd2.vehicle_id
LEFT JOIN Armor_Data ad1 ON v1.vehicle_id = ad1.vehicle_id
LEFT JOIN Armor_Data ad2 ON v2.vehicle_id = ad2.vehicle_id
WHERE v1.battle_rating = 5.7
ORDER BY v1.vehicle_name, v2.vehicle_name;

-- Query 4: Get average stats by nation and BR range
SELECT 
    n.nation_name,
    FLOOR(v.battle_rating) as br_floor,
    COUNT(*) as vehicle_count,
    AVG(v.repair_cost_rb) as avg_repair_cost,
    AVG(pd.max_speed_forward) as avg_speed,
    AVG(pd.engine_power) as avg_power
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
LEFT JOIN Performance_Data pd ON v.vehicle_id = pd.vehicle_id
WHERE v.battle_rating BETWEEN 3.0 AND 7.0
GROUP BY n.nation_name, FLOOR(v.battle_rating)
ORDER BY n.nation_name, br_floor;

-- Query 5: Find vehicles with specific weapon types
SELECT DISTINCT
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    w.weapon_name,
    w.caliber
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
JOIN Vehicle_Weapons vw ON v.vehicle_id = vw.vehicle_id
JOIN Weapons w ON vw.weapon_id = w.weapon_id
WHERE w.weapon_type = 'CANNON'
  AND w.caliber >= 100
ORDER BY w.caliber DESC, v.battle_rating;

-- Query 6: Get most common weapons by vehicle type
SELECT 
    vt.type_name,
    w.weapon_name,
    w.weapon_type,
    COUNT(*) as usage_count
FROM Vehicle_Weapons vw
JOIN Weapons w ON vw.weapon_id = w.weapon_id
JOIN Vehicles v ON vw.vehicle_id = v.vehicle_id
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
JOIN Vehicle_Types vt ON vs.type_id = vt.type_id
GROUP BY vt.type_name, w.weapon_name, w.weapon_type
HAVING COUNT(*) > 1
ORDER BY vt.type_name, usage_count DESC;

-- Query 7: Get BR distribution by nation
SELECT 
    n.nation_name,
    v.battle_rating,
    COUNT(*) as count
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
GROUP BY n.nation_name, v.battle_rating
ORDER BY n.nation_name, v.battle_rating;

-- Query 8: Find vehicles with best power-to-weight ratio
SELECT 
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    pd.power_to_weight_ratio,
    pd.engine_power,
    pd.weight
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
JOIN Performance_Data pd ON v.vehicle_id = pd.vehicle_id
WHERE pd.power_to_weight_ratio IS NOT NULL
ORDER BY pd.power_to_weight_ratio DESC
LIMIT 15;

-- Query 9: Get vehicles research costs by rank
SELECT 
    rank_level,
    COUNT(*) as vehicle_count,
    MIN(research_points) as min_rp,
    AVG(research_points) as avg_rp,
    MAX(research_points) as max_rp
FROM Vehicles
WHERE research_points > 0
GROUP BY rank_level
ORDER BY rank_level;

-- Query 10: Find vehicles with composite armor
SELECT 
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    ad.armor_type,
    ad.hull_front_upper,
    ad.turret_front
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
JOIN Armor_Data ad ON v.vehicle_id = ad.vehicle_id
WHERE ad.has_composite = TRUE
   OR ad.armor_type LIKE '%Composite%'
ORDER BY v.battle_rating DESC;
