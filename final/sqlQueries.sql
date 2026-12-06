-- Insert quests table
INSERT INTO quests
(quest_id, quest_name, quest_desc, item_name, biome_name, enemy_name, achievement_name)
VALUES
(1, 'Forgotton Arena', 'Defeat the Forgotton Knight', NULL, 'Forgotten Crossroads', NULL, NULL),
(2, 'Protector of Hallownest', 'Defeat Hornet', 'Mothwing Cloak', 'Greenpath', NULL, NULL),
(3, 'Triple Threat', 'Defeat Mantis Lords', 'Mantis Claw', 'Fungal Wastes', 'Mantis Lords', 'Respect'),
(4, 'Grubfather', 'Collect all the grubs', 'Grubberfly''s Elegy', 'Forgotten Crossroads', NULL, NULL),
(5, 'Freeing Souls', 'Defeat the Collector', 'Collector''s Map', 'Love House', 'The Collector', 'Obsession'),
(6, 'Love so Toxic', 'Find Isma', 'Isma''s Tear', 'Royal Waterways', NULL, NULL),
(7, 'True Hunter', 'Complete the Hunters Journal', 'Hunter''s Journal', 'Greenpath', NULL, NULL),
(8, 'Mourner''s Solace', 'Deliver the Delicate Flower to the grave', 'Delicate Flower', NULL, NULL, 'Solace'),
(9, 'A World Reborn', 'Defeat Absolute Radiance', NULL, NULL, NULL, 'Embrace the Void');

-- Biome checker
SELECT b.biome_name, b.room_count,
COUNT(e.enemy_id) AS enemy_types,
ROUND(AVG(e.health), 1) AS avg_enemy_health,
SUM(e.amount_killed) AS total_kills
FROM biomes b
JOIN enemies e ON LOWER(e.biome_name) = LOWER(b.biome_name)
GROUP BY b.biome_name, b.room_count
HAVING COUNT(e.enemy_id) >= 1
ORDER BY total_kills DESC, avg_enemy_health DESC;

-- Completion checker
SELECT q.quest_name, q.quest_desc, a.achievement_name, a.achievement_rarity,
e.enemy_name, e.health AS enemy_health, e.biome_name
FROM quests q
JOIN achievements a ON q.achievement_name = a.achievement_name
LEFT JOIN enemies e ON q.enemy_name = e.enemy_name
WHERE a.completed = 'T'
ORDER BY e.health DESC NULLS LAST;

-- Shop checker
SELECT s.shop_name, s.biome_name,
COUNT(i.item_id) AS item_types_bought,
SUM(i.amount) AS total_units_bought,
s.total_cost
FROM shops s
JOIN items i ON i.shop_name = s.shop_name
WHERE i.purchased = 'Y'
GROUP BY s.shop_id, s.shop_name, s.biome_name, s.total_cost
ORDER BY total_units_bought DESC;

--Achievement checker
SELECT achievement_rarity,
COUNT(*) AS total_achievements,
SUM(CASE WHEN completed = 'T' THEN 1 ELSE 0 END) AS completed_count,
ROUND(100.0 * SUM(CASE WHEN completed = 'T' THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_completed
FROM achievements
GROUP BY achievement_rarity
ORDER BY pct_completed DESC;
