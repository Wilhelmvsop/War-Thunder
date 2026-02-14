-- ============================================
-- Basic Queries for War Thunder Database
-- ============================================

-- Query 1: Get all vehicles from a specific nation
SELECT 
    v.vehicle_name,
    v.battle_rating,
    v.rank_level,
    n.nation_name,
    vs.subtype_name
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
WHERE n.nation_code = 'USA'
ORDER BY v.battle_rating;

-- Query 2: Get vehicles within a BR range
SELECT 
    vehicle_name,
    battle_rating,
    rank_level,
    repair_cost_rb
FROM Vehicles
WHERE battle_rating BETWEEN 5.0 AND 6.0
ORDER BY battle_rating, vehicle_name;

-- Query 3: Get all premium vehicles
SELECT 
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    v.purchase_cost_ge
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
WHERE v.is_premium = TRUE
ORDER BY v.battle_rating;

-- Query 4: Get vehicles by type and nation
SELECT 
    v.vehicle_name,
    v.battle_rating,
    v.rank_level,
    vs.subtype_name
FROM Vehicles v
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
JOIN Vehicle_Types vt ON vs.type_id = vt.type_id
WHERE vt.type_code = 'GROUND'
  AND v.nation_id = 3  -- Germany
ORDER BY v.battle_rating;

-- Query 5: Get top 10 most expensive repair costs
SELECT 
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    v.repair_cost_rb
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
ORDER BY v.repair_cost_rb DESC
LIMIT 10;

-- Query 6: Count vehicles by nation
SELECT 
    n.nation_name,
    COUNT(*) as vehicle_count
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
GROUP BY n.nation_name
ORDER BY vehicle_count DESC;

-- Query 7: Get vehicles with their weapons
SELECT 
    v.vehicle_name,
    w.weapon_name,
    w.weapon_type,
    vw.weapon_position,
    vw.is_primary
FROM Vehicles v
JOIN Vehicle_Weapons vw ON v.vehicle_id = vw.vehicle_id
JOIN Weapons w ON vw.weapon_id = w.weapon_id
WHERE v.vehicle_name LIKE '%Sherman%'
ORDER BY vw.is_primary DESC;

-- Query 8: Get ground vehicles with armor data
SELECT 
    v.vehicle_name,
    v.battle_rating,
    ad.hull_front_upper,
    ad.turret_front,
    ad.armor_type
FROM Vehicles v
JOIN Armor_Data ad ON v.vehicle_id = ad.vehicle_id
WHERE v.battle_rating >= 5.0
ORDER BY ad.turret_front DESC;

-- Query 9: Get aircraft with performance data
SELECT 
    v.vehicle_name,
    n.nation_name,
    v.battle_rating,
    pd.max_speed_forward,
    pd.climb_rate
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
JOIN Performance_Data pd ON v.vehicle_id = pd.vehicle_id
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
JOIN Vehicle_Types vt ON vs.type_id = vt.type_id
WHERE vt.type_code = 'AIR'
ORDER BY pd.max_speed_forward DESC;

-- Query 10: Get vehicles by manufacturer
SELECT 
    manufacturer,
    COUNT(*) as vehicle_count
FROM Vehicles
WHERE manufacturer IS NOT NULL
GROUP BY manufacturer
ORDER BY vehicle_count DESC;
