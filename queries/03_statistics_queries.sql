-- ============================================
-- Statistical Analysis Queries
-- ============================================

-- Query 1: Overall database statistics
SELECT 
    'Total Vehicles' as metric,
    COUNT(*) as value
FROM Vehicles
UNION ALL
SELECT 
    'Total Nations',
    COUNT(*)
FROM Nations
UNION ALL
SELECT 
    'Total Weapons',
    COUNT(*)
FROM Weapons
UNION ALL
SELECT 
    'Premium Vehicles',
    COUNT(*)
FROM Vehicles
WHERE is_premium = TRUE;

-- Query 2: Vehicle distribution by type
SELECT 
    vt.type_name,
    vs.subtype_name,
    COUNT(*) as vehicle_count
FROM Vehicles v
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
JOIN Vehicle_Types vt ON vs.type_id = vt.type_id
GROUP BY vt.type_name, vs.subtype_name
ORDER BY vt.type_name, vehicle_count DESC;

-- Query 3: Average repair costs by nation and rank
SELECT 
    n.nation_name,
    v.rank_level,
    COUNT(*) as vehicle_count,
    AVG(v.repair_cost_rb) as avg_rb_repair,
    MIN(v.repair_cost_rb) as min_repair,
    MAX(v.repair_cost_rb) as max_repair
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
WHERE v.repair_cost_rb > 0
GROUP BY n.nation_name, v.rank_level
ORDER BY n.nation_name, v.rank_level;

-- Query 4: BR density analysis
SELECT 
    battle_rating,
    COUNT(*) as vehicle_count,
    COUNT(CASE WHEN is_premium THEN 1 END) as premium_count,
    AVG(repair_cost_rb) as avg_repair_cost
FROM Vehicles
GROUP BY battle_rating
ORDER BY battle_rating;

-- Query 5: Nation vehicle coverage by rank
SELECT 
    n.nation_name,
    COUNT(CASE WHEN v.rank_level = 'I' THEN 1 END) as rank_i,
    COUNT(CASE WHEN v.rank_level = 'II' THEN 1 END) as rank_ii,
    COUNT(CASE WHEN v.rank_level = 'III' THEN 1 END) as rank_iii,
    COUNT(CASE WHEN v.rank_level = 'IV' THEN 1 END) as rank_iv,
    COUNT(CASE WHEN v.rank_level = 'V' THEN 1 END) as rank_v,
    COUNT(CASE WHEN v.rank_level = 'VI' THEN 1 END) as rank_vi,
    COUNT(CASE WHEN v.rank_level = 'VII' THEN 1 END) as rank_vii,
    COUNT(CASE WHEN v.rank_level = 'VIII' THEN 1 END) as rank_viii,
    COUNT(*) as total
FROM Nations n
LEFT JOIN Vehicles v ON n.nation_id = v.nation_id
GROUP BY n.nation_name
ORDER BY total DESC;

-- Query 6: Weapon caliber distribution
SELECT 
    weapon_type,
    CASE 
        WHEN caliber < 20 THEN '< 20mm'
        WHEN caliber < 50 THEN '20-49mm'
        WHEN caliber < 100 THEN '50-99mm'
        WHEN caliber < 150 THEN '100-149mm'
        ELSE '>= 150mm'
    END as caliber_range,
    COUNT(*) as weapon_count
FROM Weapons
WHERE caliber IS NOT NULL
GROUP BY weapon_type, caliber_range
ORDER BY weapon_type, caliber_range;

-- Query 7: Performance comparison by vehicle type
SELECT 
    vt.type_name,
    COUNT(*) as vehicle_count,
    AVG(pd.max_speed_forward) as avg_speed,
    MAX(pd.max_speed_forward) as max_speed,
    AVG(pd.engine_power) as avg_power,
    AVG(pd.weight) as avg_weight
FROM Vehicles v
JOIN Vehicle_Subtypes vs ON v.subtype_id = vs.subtype_id
JOIN Vehicle_Types vt ON vs.type_id = vt.type_id
LEFT JOIN Performance_Data pd ON v.vehicle_id = pd.vehicle_id
GROUP BY vt.type_name;

-- Query 8: Research points progression by rank
SELECT 
    rank_level,
    MIN(research_points) as min_rp,
    AVG(research_points) as avg_rp,
    MAX(research_points) as max_rp,
    STDDEV(research_points) as stddev_rp
FROM Vehicles
WHERE research_points > 0
GROUP BY rank_level
ORDER BY rank_level;

-- Query 9: Premium vs Regular vehicle comparison
SELECT 
    CASE WHEN is_premium THEN 'Premium' ELSE 'Regular' END as vehicle_type,
    COUNT(*) as count,
    AVG(battle_rating) as avg_br,
    AVG(repair_cost_rb) as avg_repair,
    AVG(research_points) as avg_rp_cost
FROM Vehicles
GROUP BY is_premium;

-- Query 10: Armor protection levels by BR range
SELECT 
    FLOOR(v.battle_rating) as br_floor,
    COUNT(*) as vehicle_count,
    AVG(ad.hull_front_upper) as avg_hull_armor,
    AVG(ad.turret_front) as avg_turret_armor,
    MAX(ad.turret_front) as max_turret_armor
FROM Vehicles v
LEFT JOIN Armor_Data ad ON v.vehicle_id = ad.vehicle_id
WHERE ad.armor_id IS NOT NULL
GROUP BY FLOOR(v.battle_rating)
ORDER BY br_floor;

-- Query 11: Age distribution of vehicles
SELECT 
    CASE 
        WHEN year_introduced < 1940 THEN 'Pre-1940'
        WHEN year_introduced < 1950 THEN '1940s'
        WHEN year_introduced < 1960 THEN '1950s'
        WHEN year_introduced < 1970 THEN '1960s'
        WHEN year_introduced < 1980 THEN '1970s'
        WHEN year_introduced < 1990 THEN '1980s'
        WHEN year_introduced < 2000 THEN '1990s'
        ELSE '2000+'
    END as era,
    COUNT(*) as vehicle_count,
    AVG(battle_rating) as avg_br
FROM Vehicles
WHERE year_introduced IS NOT NULL
GROUP BY era
ORDER BY MIN(year_introduced);

-- Query 12: Weapons per vehicle analysis
SELECT 
    v.vehicle_id,
    v.vehicle_name,
    n.nation_name,
    COUNT(vw.weapon_id) as weapon_count,
    SUM(vw.ammo_count) as total_ammo
FROM Vehicles v
JOIN Nations n ON v.nation_id = n.nation_id
LEFT JOIN Vehicle_Weapons vw ON v.vehicle_id = vw.vehicle_id
GROUP BY v.vehicle_id, v.vehicle_name, n.nation_name
ORDER BY weapon_count DESC, total_ammo DESC
LIMIT 20;
