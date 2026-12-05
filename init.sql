/*
 Navicat Premium Dump SQL

 Source Server         : honeypot
 Source Server Type    : MariaDB
 Source Server Version : 130002 (13.0.2-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : my data

 Target Server Type    : MariaDB
 Target Server Version : 130002 (13.0.2-MariaDB)
 File Encoding         : 65001

 Date: 05/12/2026 20:17:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for battles
-- ----------------------------
DROP TABLE IF EXISTS `battles`;
CREATE TABLE `battles`  (
  `battle_id` int(11) NOT NULL AUTO_INCREMENT,
  `location_id` int(11) NULL DEFAULT NULL,
  `attacker_id` int(11) NULL DEFAULT NULL,
  `defender_id` int(11) NULL DEFAULT NULL,
  `winner_id` int(11) NULL DEFAULT NULL,
  `episode_count` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`battle_id`) USING BTREE,
  INDEX `location_id`(`location_id` ASC) USING BTREE,
  INDEX `attacker_id`(`attacker_id` ASC) USING BTREE,
  INDEX `defender_id`(`defender_id` ASC) USING BTREE,
  INDEX `winner_id`(`winner_id` ASC) USING BTREE,
  CONSTRAINT `fk_1` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_2` FOREIGN KEY (`attacker_id`) REFERENCES `characters` (`id_characters`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_3` FOREIGN KEY (`defender_id`) REFERENCES `characters` (`id_characters`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_4` FOREIGN KEY (`winner_id`) REFERENCES `characters` (`id_characters`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of battles
-- ----------------------------
INSERT INTO `battles` VALUES (1, 2, 2, 1, 1, 2);
INSERT INTO `battles` VALUES (2, 3, 11, 8, 8, 1);
INSERT INTO `battles` VALUES (3, 6, 14, 9, 14, 2);
INSERT INTO `battles` VALUES (4, 8, 12, 8, 8, 2);
INSERT INTO `battles` VALUES (5, 9, 19, 17, 17, 1);
INSERT INTO `battles` VALUES (6, 10, 20, 18, 18, 2);
INSERT INTO `battles` VALUES (7, 12, 24, 20, 20, 2);
INSERT INTO `battles` VALUES (8, 16, 23, 20, 20, 2);
INSERT INTO `battles` VALUES (9, 20, 25, 20, 20, 3);
INSERT INTO `battles` VALUES (10, 20, 2, 17, 17, 4);
INSERT INTO `battles` VALUES (11, 21, 34, 27, 26, 2);
INSERT INTO `battles` VALUES (12, 21, 33, 27, 26, 2);
INSERT INTO `battles` VALUES (13, 21, 30, 32, 30, 2);
INSERT INTO `battles` VALUES (14, 21, 30, 26, 26, 4);
INSERT INTO `battles` VALUES (15, 22, 37, 36, 36, 2);
INSERT INTO `battles` VALUES (16, 24, 39, 38, 39, 3);
INSERT INTO `battles` VALUES (17, 7, 43, 37, 43, 2);
INSERT INTO `battles` VALUES (18, 26, 45, 44, 44, 3);
INSERT INTO `battles` VALUES (19, 6, 43, 36, 36, 3);
INSERT INTO `battles` VALUES (20, 27, 52, 46, 52, 3);
INSERT INTO `battles` VALUES (21, 27, 52, 51, 51, 2);
INSERT INTO `battles` VALUES (22, 29, 58, 53, 58, 3);
INSERT INTO `battles` VALUES (23, 31, 59, 57, 57, 2);
INSERT INTO `battles` VALUES (24, 33, 57, 53, 53, 4);

-- ----------------------------
-- Table structure for character_stands
-- ----------------------------
DROP TABLE IF EXISTS `character_stands`;
CREATE TABLE `character_stands`  (
  `link_id` int(11) NOT NULL AUTO_INCREMENT,
  `id_characters` int(11) NOT NULL,
  `stand_id` int(11) NOT NULL,
  `acquisition_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_primary_user` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`link_id`) USING BTREE,
  INDEX `id_characters`(`id_characters` ASC) USING BTREE,
  INDEX `stand_id`(`stand_id` ASC) USING BTREE,
  CONSTRAINT `fk_5` FOREIGN KEY (`id_characters`) REFERENCES `characters` (`id_characters`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_6` FOREIGN KEY (`stand_id`) REFERENCES `stands` (`stand_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of character_stands
-- ----------------------------
INSERT INTO `character_stands` VALUES (1, 2, 1, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (2, 8, 2, 'Hamon Mastery', 1);
INSERT INTO `character_stands` VALUES (3, 17, 3, 'Bloodline Awakening', 1);
INSERT INTO `character_stands` VALUES (4, 18, 4, 'Since birth', 1);
INSERT INTO `character_stands` VALUES (5, 19, 5, 'Since birth', 1);
INSERT INTO `character_stands` VALUES (6, 20, 6, 'Since birth', 1);
INSERT INTO `character_stands` VALUES (7, 21, 7, 'Since birth', 1);
INSERT INTO `character_stands` VALUES (8, 23, 8, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (9, 24, 9, 'Unknown', 1);
INSERT INTO `character_stands` VALUES (10, 25, 10, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (11, 26, 11, 'Bloodline Awakening', 1);
INSERT INTO `character_stands` VALUES (12, 27, 12, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (13, 28, 13, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (14, 29, 14, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (15, 30, 15, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (16, 32, 16, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (17, 33, 17, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (18, 34, 18, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (19, 36, 19, 'Bloodline Awakening', 1);
INSERT INTO `character_stands` VALUES (20, 36, 20, 'Pierced by the Requiem Arrow', 1);
INSERT INTO `character_stands` VALUES (21, 37, 21, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (22, 38, 22, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (23, 39, 23, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (24, 40, 24, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (25, 41, 25, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (26, 42, 26, 'Bloodline Awakening', 1);
INSERT INTO `character_stands` VALUES (27, 43, 27, 'Unknown', 1);
INSERT INTO `character_stands` VALUES (28, 44, 28, 'Granted by Diavolo', 0);
INSERT INTO `character_stands` VALUES (29, 45, 29, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (30, 46, 30, 'Pierced by an Arrow shard', 1);
INSERT INTO `character_stands` VALUES (31, 47, 31, 'Pierced by an Arrow shard', 1);
INSERT INTO `character_stands` VALUES (32, 48, 32, 'Stand Disc from Pucci', 1);
INSERT INTO `character_stands` VALUES (33, 49, 33, 'Bloodline Awakening', 1);
INSERT INTO `character_stands` VALUES (34, 50, 34, 'Innate awakening', 1);
INSERT INTO `character_stands` VALUES (35, 51, 35, 'Innate awakening', 1);
INSERT INTO `character_stands` VALUES (36, 52, 36, 'Pierced by the Arrow', 1);
INSERT INTO `character_stands` VALUES (37, 52, 37, 'Fusion with the Green Baby', 1);
INSERT INTO `character_stands` VALUES (38, 52, 38, 'Gravitational evolution', 1);
INSERT INTO `character_stands` VALUES (39, 53, 39, 'Saint\'s Corpse Part', 1);
INSERT INTO `character_stands` VALUES (40, 54, 40, 'Mastery of the Golden Spin', 1);
INSERT INTO `character_stands` VALUES (41, 55, 41, 'Saint\'s Corpse Part', 1);
INSERT INTO `character_stands` VALUES (42, 57, 42, 'Saint\'s Corpse Part', 1);
INSERT INTO `character_stands` VALUES (43, 58, 43, 'Saint\'s Corpse Eye', 1);
INSERT INTO `character_stands` VALUES (44, 59, 44, 'Saint\'s Corpse Part', 1);

-- ----------------------------
-- Table structure for characters
-- ----------------------------
DROP TABLE IF EXISTS `characters`;
CREATE TABLE `characters`  (
  `id_characters` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `last_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nationality` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `debut_part_identifier` int(11) NOT NULL,
  PRIMARY KEY (`id_characters`) USING BTREE,
  INDEX `debut_part_identifier`(`debut_part_identifier` ASC) USING BTREE,
  CONSTRAINT `fk_7` FOREIGN KEY (`debut_part_identifier`) REFERENCES `plot` (`part_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of characters
-- ----------------------------
INSERT INTO `characters` VALUES (1, 'Jonathan', 'Joestar', 'Protagonist', 'British', 'Deceased', 1);
INSERT INTO `characters` VALUES (2, 'Dio', 'Brando', 'Antagonist', 'British', 'Deceased', 1);
INSERT INTO `characters` VALUES (3, 'Robert E. O.', 'Speedwagon', 'Ally', 'British', 'Deceased', 1);
INSERT INTO `characters` VALUES (4, 'Will Anthonio', 'Zeppeli', 'Ally', 'Italian', 'Deceased', 1);
INSERT INTO `characters` VALUES (5, 'Erina', 'Pendleton', 'Ally', 'British', 'Deceased', 1);
INSERT INTO `characters` VALUES (6, 'George', 'Joestar I', 'Supporting character', 'British', 'Deceased', 1);
INSERT INTO `characters` VALUES (7, 'Straizo', NULL, 'Antagonist', 'Tibetan', 'Deceased', 1);
INSERT INTO `characters` VALUES (8, 'Joseph', 'Joestar', 'Protagonist', 'British', 'Alive', 2);
INSERT INTO `characters` VALUES (9, 'Caesar Anthonio', 'Zeppeli', 'Ally', 'Italian', 'Deceased', 2);
INSERT INTO `characters` VALUES (10, 'Lisa', 'Lisa', 'Ally', 'British', 'Deceased', 2);
INSERT INTO `characters` VALUES (11, 'Rudol', 'von Stroheim', 'Ally', 'German', 'Deceased', 2);
INSERT INTO `characters` VALUES (12, 'Kars', NULL, 'Antagonist', 'Pillar Men', 'Alive', 2);
INSERT INTO `characters` VALUES (13, 'Esidisi', NULL, 'Antagonist', 'Pillar Men', 'Deceased', 2);
INSERT INTO `characters` VALUES (14, 'Wamuu', NULL, 'Antagonist', 'Pillar Men', 'Deceased', 2);
INSERT INTO `characters` VALUES (15, 'Santana', NULL, 'Antagonist', 'Pillar Men', 'Alive', 2);
INSERT INTO `characters` VALUES (16, 'Suzi', 'Q', 'Ally', 'Italian', 'Alive', 2);
INSERT INTO `characters` VALUES (17, 'Jotaro', 'Kujo', 'Protagonist', 'Japanese', 'Deceased', 3);
INSERT INTO `characters` VALUES (18, 'Muhammad', 'Avdol', 'Ally', 'Egyptian', 'Deceased', 3);
INSERT INTO `characters` VALUES (19, 'Noriaki', 'Kakyoin', 'Ally', 'Japanese', 'Deceased', 3);
INSERT INTO `characters` VALUES (20, 'Jean Pierre', 'Polnareff', 'Ally', 'French', 'Alive', 3);
INSERT INTO `characters` VALUES (21, 'Iggy', NULL, 'Ally', 'American', 'Deceased', 3);
INSERT INTO `characters` VALUES (22, 'Holy', 'Kujo', 'Supporting character', 'British-Japanese', 'Alive', 3);
INSERT INTO `characters` VALUES (23, 'Enya', 'Geil', 'Antagonist', 'Unknown', 'Deceased', 3);
INSERT INTO `characters` VALUES (24, 'Hol', 'Horse', 'Antagonist', 'Unknown', 'Alive', 3);
INSERT INTO `characters` VALUES (25, 'Vanilla', 'Ice', 'Antagonist', 'Unknown', 'Deceased', 3);
INSERT INTO `characters` VALUES (26, 'Josuke', 'Higashikata', 'Protagonist', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (27, 'Okuyasu', 'Nijimura', 'Ally', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (28, 'Koichi', 'Hirose', 'Ally', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (29, 'Rohan', 'Kishibe', 'Ally', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (30, 'Yoshikage', 'Kira', 'Antagonist', 'Japanese', 'Deceased', 4);
INSERT INTO `characters` VALUES (31, 'Reimi', 'Sugimoto', 'Ally', 'Japanese', 'Deceased', 4);
INSERT INTO `characters` VALUES (32, 'Shigekiyo', 'Yangu', 'Ally', 'Japanese', 'Deceased', 4);
INSERT INTO `characters` VALUES (33, 'Akira', 'Otoishi', 'Antagonist', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (34, 'Keicho', 'Nijimura', 'Antagonist', 'Japanese', 'Deceased', 4);
INSERT INTO `characters` VALUES (35, 'Hayato', 'Kawajiri', 'Ally', 'Japanese', 'Alive', 4);
INSERT INTO `characters` VALUES (36, 'Giorno', 'Giovanna', 'Protagonist', 'British-Japanese', 'Alive', 5);
INSERT INTO `characters` VALUES (37, 'Bruno', 'Bucciarati', 'Ally', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (38, 'Guido', 'Mista', 'Ally', 'Italian', 'Alive', 5);
INSERT INTO `characters` VALUES (39, 'Narancia', 'Ghirga', 'Ally', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (40, 'Leone', 'Abbacchio', 'Ally', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (41, 'Pannacotta', 'Fugo', 'Ally', 'Italian', 'Alive', 5);
INSERT INTO `characters` VALUES (42, 'Trish', 'Una', 'Ally', 'Italian', 'Alive', 5);
INSERT INTO `characters` VALUES (43, 'Diavolo', NULL, 'Antagonist', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (44, 'Vinegar', 'Doppio', 'Antagonist', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (45, 'Risotto', 'Nero', 'Antagonist', 'Italian', 'Deceased', 5);
INSERT INTO `characters` VALUES (46, 'Jolyne', 'Cujoh', 'Protagonist', 'American', 'Deceased', 6);
INSERT INTO `characters` VALUES (47, 'Ermes', 'Costello', 'Ally', 'Mexican-American', 'Deceased', 6);
INSERT INTO `characters` VALUES (48, 'Foo', 'Fighters', 'Ally', 'American', 'Deceased', 6);
INSERT INTO `characters` VALUES (49, 'Weather', 'Report', 'Ally', 'Italian-American', 'Deceased', 6);
INSERT INTO `characters` VALUES (50, 'Narciso', 'Anasui', 'Ally', 'American', 'Deceased', 6);
INSERT INTO `characters` VALUES (51, 'Emporio', 'Alnino', 'Ally', 'American', 'Alive', 6);
INSERT INTO `characters` VALUES (52, 'Enrico', 'Pucci', 'Antagonist', 'Italian-American', 'Deceased', 6);
INSERT INTO `characters` VALUES (53, 'Johnny', 'Joestar', 'Protagonist', 'American', 'Deceased', 7);
INSERT INTO `characters` VALUES (54, 'Gyro', 'Zeppeli', 'Ally', 'Neapolitan', 'Deceased', 7);
INSERT INTO `characters` VALUES (55, 'Lucy', 'Steel', 'Ally', 'American', 'Alive', 7);
INSERT INTO `characters` VALUES (56, 'Steven', 'Steel', 'Ally', 'American', 'Alive', 7);
INSERT INTO `characters` VALUES (57, 'Funny', 'Valentine', 'Antagonist', 'American', 'Deceased', 7);
INSERT INTO `characters` VALUES (58, 'Diego', 'Brando', 'Antagonist', 'British', 'Deceased', 7);
INSERT INTO `characters` VALUES (59, 'Hot', 'Pants', 'Ally', 'American', 'Deceased', 7);

-- ----------------------------
-- Table structure for location
-- ----------------------------
DROP TABLE IF EXISTS `location`;
CREATE TABLE `location`  (
  `location_id` int(11) NOT NULL AUTO_INCREMENT,
  `location_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `country` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`location_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of location
-- ----------------------------
INSERT INTO `location` VALUES (1, 'Kent County', 'United Kingdom');
INSERT INTO `location` VALUES (2, 'London', 'United Kingdom');
INSERT INTO `location` VALUES (3, 'New York', 'USA');
INSERT INTO `location` VALUES (4, 'Desert areas', 'Mexico');
INSERT INTO `location` VALUES (5, 'Military bases', 'Mexico');
INSERT INTO `location` VALUES (6, 'Rome', 'Italy');
INSERT INTO `location` VALUES (7, 'Venice', 'Italy');
INSERT INTO `location` VALUES (8, 'St. Moritz surroundings', 'Switzerland');
INSERT INTO `location` VALUES (9, 'Tokyo', 'Japan');
INSERT INTO `location` VALUES (10, 'Hong Kong', 'China');
INSERT INTO `location` VALUES (11, 'Singapore', 'Singapore');
INSERT INTO `location` VALUES (12, 'Kolkata', 'India');
INSERT INTO `location` VALUES (13, 'Varanasi', 'India');
INSERT INTO `location` VALUES (14, 'Karachi', 'Pakistan');
INSERT INTO `location` VALUES (15, 'Desert areas', 'Pakistan');
INSERT INTO `location` VALUES (16, 'Desert areas', 'Saudi Arabia');
INSERT INTO `location` VALUES (17, 'Aswan', 'Egypt');
INSERT INTO `location` VALUES (18, 'Luxor', 'Egypt');
INSERT INTO `location` VALUES (19, 'Kom Ombo', 'Egypt');
INSERT INTO `location` VALUES (20, 'Cairo', 'Egypt');
INSERT INTO `location` VALUES (21, 'Morioh', 'Japan');
INSERT INTO `location` VALUES (22, 'Naples', 'Italy');
INSERT INTO `location` VALUES (23, 'Capri', 'Italy');
INSERT INTO `location` VALUES (24, 'Pompeii', 'Italy');
INSERT INTO `location` VALUES (25, 'Florence', 'Italy');
INSERT INTO `location` VALUES (26, 'Sardinia', 'Italy');
INSERT INTO `location` VALUES (27, 'Florida', 'USA');
INSERT INTO `location` VALUES (28, 'San Diego', 'USA');
INSERT INTO `location` VALUES (29, 'Arizona deserts', 'USA');
INSERT INTO `location` VALUES (30, 'Monument Valley', 'USA');
INSERT INTO `location` VALUES (31, 'Kansas City', 'USA');
INSERT INTO `location` VALUES (32, 'Chicago', 'USA');
INSERT INTO `location` VALUES (33, 'Philadelphia', 'USA');
INSERT INTO `location` VALUES (34, 'Hawaii', 'USA');
INSERT INTO `location` VALUES (35, 'O\'ahu', 'USA');

-- ----------------------------
-- Table structure for music
-- ----------------------------
DROP TABLE IF EXISTS `music`;
CREATE TABLE `music`  (
  `reference_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `artist` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `genre` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `release_year` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`reference_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of music
-- ----------------------------
INSERT INTO `music` VALUES (1, 'The World', 'Dio', 'Heavy metal', 1983);
INSERT INTO `music` VALUES (2, 'The Hermit (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (3, 'The Star (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (4, 'The Magician (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (5, 'The Hierophant (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (6, 'The Chariot (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (7, 'The Fool (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (8, 'Justice (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (9, 'The Emperor (Tarot card)', NULL, NULL, 1450);
INSERT INTO `music` VALUES (10, 'Cream', 'Cream', 'Blues rock', 1966);
INSERT INTO `music` VALUES (11, 'Shine On You Crazy Diamond', 'Pink Floyd', 'Progressive rock', 1975);
INSERT INTO `music` VALUES (12, 'The Band', 'The Band', 'Roots rock', 1967);
INSERT INTO `music` VALUES (13, 'Echoes', 'Pink Floyd', 'Progressive rock', 1971);
INSERT INTO `music` VALUES (14, 'Knockin\' on Heaven\'s Door', 'Bob Dylan', 'Folk rock', 1973);
INSERT INTO `music` VALUES (15, 'Killer Queen', 'Queen', 'Glam rock', 1974);
INSERT INTO `music` VALUES (16, 'Harvest', 'Neil Young', 'Folk rock', 1972);
INSERT INTO `music` VALUES (17, 'Red Hot Chili Peppers', 'Red Hot Chili Peppers', 'Funk rock', 1983);
INSERT INTO `music` VALUES (18, 'Bad Company', 'Bad Company', 'Hard rock', 1974);
INSERT INTO `music` VALUES (19, 'Gold Experience', 'Prince', 'Pop / Funk', 1995);
INSERT INTO `music` VALUES (20, 'Requiem', 'Wolfgang Amadeus Mozart', 'Classical music', 1791);
INSERT INTO `music` VALUES (21, 'Sticky Fingers', 'The Rolling Stones', 'Rock', 1971);
INSERT INTO `music` VALUES (22, 'Sex Pistols', 'Sex Pistols', 'Punk rock', 1975);
INSERT INTO `music` VALUES (23, 'Aerosmith', 'Aerosmith', 'Hard rock', 1970);
INSERT INTO `music` VALUES (24, 'Moody Blues', 'The Moody Blues', 'Progressive rock', 1964);
INSERT INTO `music` VALUES (25, 'Purple Haze', 'Jimi Hendrix', 'Psychedelic rock', 1967);
INSERT INTO `music` VALUES (26, 'Spice Girls', 'Spice Girls', 'Pop', 1994);
INSERT INTO `music` VALUES (27, 'King Crimson', 'King Crimson', 'Progressive rock', 1968);
INSERT INTO `music` VALUES (28, 'Epitaph', 'King Crimson', 'Progressive rock', 1969);
INSERT INTO `music` VALUES (29, 'Metallica', 'Metallica', 'Thrash metal', 1981);
INSERT INTO `music` VALUES (30, 'Stone Free', 'Jimi Hendrix', 'Psychedelic rock', 1966);
INSERT INTO `music` VALUES (31, 'Kiss', 'Kiss', 'Hard rock', 1973);
INSERT INTO `music` VALUES (32, 'Foo Fighters', 'Foo Fighters', 'Alternative rock', 1994);
INSERT INTO `music` VALUES (33, 'Weather Report', 'Weather Report', 'Jazz fusion', 1970);
INSERT INTO `music` VALUES (34, 'Holy Diver', 'Dio', 'Heavy metal', 1983);
INSERT INTO `music` VALUES (35, 'Burning Down the House', 'Talking Heads', 'New wave', 1983);
INSERT INTO `music` VALUES (36, 'Whitesnake', 'Whitesnake', 'Hard rock', 1978);
INSERT INTO `music` VALUES (37, 'See Moon', 'Wings', 'Pop rock', 1973);
INSERT INTO `music` VALUES (38, 'Made in Heaven', 'Queen', 'Rock', 1995);
INSERT INTO `music` VALUES (39, 'Tusk', 'Fleetwood Mac', 'Pop rock', 1979);
INSERT INTO `music` VALUES (40, 'Ballbreaker', 'AC/DC', 'Hard rock', 1995);
INSERT INTO `music` VALUES (41, 'Ticket to Ride', 'The Beatles', 'Pop rock', 1965);
INSERT INTO `music` VALUES (42, 'Dirty Deeds Done Dirt Cheap', 'AC/DC', 'Hard rock', 1976);
INSERT INTO `music` VALUES (43, 'Scary Monsters (And Super Creeps)', 'David Bowie', 'Art rock', 1980);
INSERT INTO `music` VALUES (44, 'Firestarter (Cream)', 'The Prodigy / Cream', 'Electronic / Rock', 1996);

-- ----------------------------
-- Table structure for part_locations
-- ----------------------------
DROP TABLE IF EXISTS `part_locations`;
CREATE TABLE `part_locations`  (
  `appearance_id` int(11) NOT NULL AUTO_INCREMENT,
  `part_id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL,
  PRIMARY KEY (`appearance_id`) USING BTREE,
  INDEX `part_id`(`part_id` ASC) USING BTREE,
  INDEX `location_id`(`location_id` ASC) USING BTREE,
  CONSTRAINT `fk_8` FOREIGN KEY (`part_id`) REFERENCES `plot` (`part_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_9` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of part_locations
-- ----------------------------
INSERT INTO `part_locations` VALUES (1, 1, 1);
INSERT INTO `part_locations` VALUES (2, 1, 2);
INSERT INTO `part_locations` VALUES (3, 2, 3);
INSERT INTO `part_locations` VALUES (4, 2, 4);
INSERT INTO `part_locations` VALUES (5, 2, 5);
INSERT INTO `part_locations` VALUES (6, 2, 6);
INSERT INTO `part_locations` VALUES (7, 2, 7);
INSERT INTO `part_locations` VALUES (8, 2, 8);
INSERT INTO `part_locations` VALUES (9, 3, 9);
INSERT INTO `part_locations` VALUES (10, 3, 10);
INSERT INTO `part_locations` VALUES (11, 3, 11);
INSERT INTO `part_locations` VALUES (12, 3, 12);
INSERT INTO `part_locations` VALUES (13, 3, 13);
INSERT INTO `part_locations` VALUES (14, 3, 14);
INSERT INTO `part_locations` VALUES (15, 3, 15);
INSERT INTO `part_locations` VALUES (16, 3, 16);
INSERT INTO `part_locations` VALUES (17, 3, 17);
INSERT INTO `part_locations` VALUES (18, 3, 18);
INSERT INTO `part_locations` VALUES (19, 3, 19);
INSERT INTO `part_locations` VALUES (20, 3, 20);
INSERT INTO `part_locations` VALUES (21, 4, 21);
INSERT INTO `part_locations` VALUES (22, 5, 22);
INSERT INTO `part_locations` VALUES (23, 5, 23);
INSERT INTO `part_locations` VALUES (24, 5, 24);
INSERT INTO `part_locations` VALUES (25, 5, 25);
INSERT INTO `part_locations` VALUES (26, 5, 26);
INSERT INTO `part_locations` VALUES (27, 5, 7);
INSERT INTO `part_locations` VALUES (28, 5, 6);
INSERT INTO `part_locations` VALUES (29, 6, 27);
INSERT INTO `part_locations` VALUES (30, 7, 28);
INSERT INTO `part_locations` VALUES (31, 7, 29);
INSERT INTO `part_locations` VALUES (32, 7, 30);
INSERT INTO `part_locations` VALUES (33, 7, 31);
INSERT INTO `part_locations` VALUES (34, 7, 32);
INSERT INTO `part_locations` VALUES (35, 7, 33);
INSERT INTO `part_locations` VALUES (36, 7, 3);
INSERT INTO `part_locations` VALUES (37, 8, 21);
INSERT INTO `part_locations` VALUES (38, 9, 34);
INSERT INTO `part_locations` VALUES (39, 9, 35);

-- ----------------------------
-- Table structure for plot
-- ----------------------------
DROP TABLE IF EXISTS `plot`;
CREATE TABLE `plot`  (
  `part_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `publication_start` smallint(6) NULL DEFAULT NULL,
  `publication_end` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `story_setting` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `universe` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`part_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of plot
-- ----------------------------
INSERT INTO `plot` VALUES (1, 'Phantom Blood', 1987, '1987', '1880-1889', 'Original');
INSERT INTO `plot` VALUES (2, 'Battle Tendency', 1987, '1989', '1938-1939', 'Original');
INSERT INTO `plot` VALUES (3, 'Stardust Crusaders', 1989, '1992', '1988-1989', 'Original');
INSERT INTO `plot` VALUES (4, 'Diamond Is Unbreakable', 1992, '1995', '1999', 'Original');
INSERT INTO `plot` VALUES (5, 'Golden Wind', 1995, '1999', '2001', 'Original');
INSERT INTO `plot` VALUES (6, 'Stone Ocean', 1999, '2003', '2011-2012', 'Original');
INSERT INTO `plot` VALUES (7, 'Steel Ball Run', 2004, '2011', '1890-1891', 'Alternate');
INSERT INTO `plot` VALUES (8, 'JoJolion', 2011, '2021', '2011', 'Alternate');
INSERT INTO `plot` VALUES (9, 'The JOJOLands', 2023, 'Ongoing', '2023', 'Alternate');

-- ----------------------------
-- Table structure for stand_stats
-- ----------------------------
DROP TABLE IF EXISTS `stand_stats`;
CREATE TABLE `stand_stats`  (
  `stat_id` int(11) NOT NULL AUTO_INCREMENT,
  `stand_id` int(11) NOT NULL,
  `form` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Base',
  `destructive_power` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `speed` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stat_range` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `persistence` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stat_precision` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `development_potential` enum('∞','A','B','C','D','E','None','?') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`stat_id`) USING BTREE,
  INDEX `stand_id`(`stand_id` ASC) USING BTREE,
  CONSTRAINT `fk_10` FOREIGN KEY (`stand_id`) REFERENCES `stands` (`stand_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 50 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stand_stats
-- ----------------------------
INSERT INTO `stand_stats` VALUES (1, 1, 'Base', 'A', 'A', 'C', 'A', 'B', 'B');
INSERT INTO `stand_stats` VALUES (2, 2, 'Base', 'D', 'C', 'D', 'A', 'D', 'E');
INSERT INTO `stand_stats` VALUES (3, 3, 'Base', 'A', 'A', 'C', 'A', 'A', 'A');
INSERT INTO `stand_stats` VALUES (4, 4, 'Base', 'B', 'B', 'C', 'B', 'C', 'D');
INSERT INTO `stand_stats` VALUES (5, 5, 'Base', 'C', 'B', 'A', 'B', 'C', 'D');
INSERT INTO `stand_stats` VALUES (6, 6, 'Base', 'C', 'A', 'C', 'B', 'B', 'C');
INSERT INTO `stand_stats` VALUES (7, 7, 'Base', 'B', 'C', 'D', 'C', 'D', 'C');
INSERT INTO `stand_stats` VALUES (8, 8, 'Base', 'D', 'E', 'A', 'A', 'E', 'E');
INSERT INTO `stand_stats` VALUES (9, 9, 'Base', 'B', 'B', 'B', 'C', 'E', 'E');
INSERT INTO `stand_stats` VALUES (10, 10, 'Base', 'B', 'B', 'D', 'C', 'C', 'D');
INSERT INTO `stand_stats` VALUES (11, 11, 'Base', 'A', 'A', 'D', 'B', 'B', 'C');
INSERT INTO `stand_stats` VALUES (12, 12, 'Base', 'B', 'B', 'D', 'C', 'C', 'C');
INSERT INTO `stand_stats` VALUES (13, 13, 'ACT 1', 'E', 'E', 'B', 'B', 'C', 'A');
INSERT INTO `stand_stats` VALUES (14, 13, 'ACT 2', 'C', 'D', 'B', 'B', 'C', 'A');
INSERT INTO `stand_stats` VALUES (15, 13, 'ACT 3', 'B', 'B', 'C', 'B', 'C', 'E');
INSERT INTO `stand_stats` VALUES (16, 14, 'Base', 'D', 'B', 'B', 'B', 'C', 'E');
INSERT INTO `stand_stats` VALUES (17, 15, 'Base', 'A', 'B', 'D', 'B', 'B', 'A');
INSERT INTO `stand_stats` VALUES (18, 16, 'Base', 'E', 'B', 'A', 'A', 'E', 'E');
INSERT INTO `stand_stats` VALUES (19, 17, 'Base', 'A', 'A', 'A', 'A', 'C', 'A');
INSERT INTO `stand_stats` VALUES (20, 18, 'Base', 'B', 'C', 'D', 'B', 'C', 'E');
INSERT INTO `stand_stats` VALUES (21, 19, 'Base', 'C', 'A', 'C', 'D', 'C', 'A');
INSERT INTO `stand_stats` VALUES (22, 20, 'Base', 'None', 'None', 'None', 'None', 'None', 'None');
INSERT INTO `stand_stats` VALUES (23, 21, 'Base', 'A', 'A', 'C', 'D', 'C', 'D');
INSERT INTO `stand_stats` VALUES (24, 22, 'Base', 'E', 'C', 'B', 'A', 'A', 'B');
INSERT INTO `stand_stats` VALUES (25, 23, 'Base', 'B', 'B', 'B', 'C', 'E', 'E');
INSERT INTO `stand_stats` VALUES (26, 24, 'Base', 'C', 'C', 'A', 'A', 'C', 'C');
INSERT INTO `stand_stats` VALUES (27, 25, 'Base', 'A', 'B', 'C', 'E', 'E', 'B');
INSERT INTO `stand_stats` VALUES (28, 26, 'Base', 'A', 'A', 'C', 'B', 'D', 'C');
INSERT INTO `stand_stats` VALUES (29, 27, 'Base', 'A', 'A', 'E', 'E', 'E', 'E');
INSERT INTO `stand_stats` VALUES (30, 28, 'Base', 'None', 'None', 'None', 'None', 'None', 'None');
INSERT INTO `stand_stats` VALUES (31, 29, 'Base', 'C', 'C', 'C', 'A', 'C', 'C');
INSERT INTO `stand_stats` VALUES (32, 30, 'Base', 'A', 'B', 'C', 'A', 'C', 'A');
INSERT INTO `stand_stats` VALUES (33, 31, 'Base', 'A', 'A', 'A', 'A', 'C', 'A');
INSERT INTO `stand_stats` VALUES (34, 32, 'Base', 'B', 'A', 'C', 'A', 'C', 'B');
INSERT INTO `stand_stats` VALUES (35, 33, 'Base', 'A', 'B', 'C', 'A', 'E', 'A');
INSERT INTO `stand_stats` VALUES (36, 34, 'Base', 'A', 'A', 'E', 'C', 'B', 'B');
INSERT INTO `stand_stats` VALUES (37, 35, 'Base', 'None', 'None', 'None', 'None', 'None', 'None');
INSERT INTO `stand_stats` VALUES (38, 36, 'Base', '?', 'D', '?', 'A', '?', '?');
INSERT INTO `stand_stats` VALUES (39, 37, 'Base', 'None', 'B', 'B', '?', '?', '?');
INSERT INTO `stand_stats` VALUES (40, 38, 'Base', 'B', '∞', 'C', 'A', 'C', 'A');
INSERT INTO `stand_stats` VALUES (41, 39, 'ACT 1', 'E', 'E', 'D', 'B', 'E', 'A');
INSERT INTO `stand_stats` VALUES (42, 39, 'ACT 2', 'D', 'D', 'B', 'C', 'D', 'A');
INSERT INTO `stand_stats` VALUES (43, 39, 'ACT 3', 'D', 'D', 'D', 'D', 'C', 'A');
INSERT INTO `stand_stats` VALUES (44, 39, 'ACT 4', 'A', 'B', 'A', 'A', 'B', 'E');
INSERT INTO `stand_stats` VALUES (45, 40, 'Base', 'A', 'A', 'D', 'B', 'C', 'B');
INSERT INTO `stand_stats` VALUES (46, 41, 'Base', 'E', 'E', 'C', 'C', 'E', 'C');
INSERT INTO `stand_stats` VALUES (47, 42, 'Base', 'A', 'A', 'C', 'A', 'A', 'A');
INSERT INTO `stand_stats` VALUES (48, 43, 'Base', 'B', 'B', 'D', 'A', 'C', 'C');
INSERT INTO `stand_stats` VALUES (49, 44, 'Base', 'D', 'C', 'C', 'B', 'E', 'D');

-- ----------------------------
-- Table structure for stands
-- ----------------------------
DROP TABLE IF EXISTS `stands`;
CREATE TABLE `stands`  (
  `stand_id` int(11) NOT NULL AUTO_INCREMENT,
  `stand_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `localized_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `stand_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ability` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `reference_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`stand_id`) USING BTREE,
  INDEX `reference_id`(`reference_id` ASC) USING BTREE,
  CONSTRAINT `fk_11` FOREIGN KEY (`reference_id`) REFERENCES `music` (`reference_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stands
-- ----------------------------
INSERT INTO `stands` VALUES (1, 'The World', 'The World', 'Close-range', 'Time stop and immense physical strength', 1);
INSERT INTO `stands` VALUES (2, 'Hermit Purple', 'Hermit Purple', 'Bound', 'Thought projection, divination, and Hamon conduction', 2);
INSERT INTO `stands` VALUES (3, 'Star Platinum', 'Star Platinum', 'Close-range', 'Superhuman speed, precision, and time stop', 3);
INSERT INTO `stands` VALUES (4, 'Magician\'s Red', 'Magician\'s Red', 'Close-range', 'Control and generation of intense fire', 4);
INSERT INTO `stands` VALUES (5, 'Hierophant Green', 'Hierophant Green', 'Long-range', 'Unraveling body into a web and firing emeralds', 5);
INSERT INTO `stands` VALUES (6, 'Silver Chariot', 'Silver Chariot', 'Close-range', 'Master swordsmanship and extreme attack speed', 6);
INSERT INTO `stands` VALUES (7, 'The Fool', 'The Fool', 'Material-bound', 'Shaping sand and creating constructs from it', 7);
INSERT INTO `stands` VALUES (8, 'Justice', 'Justice', 'Long-range', 'Controlling bodies through wounds using dense fog', 8);
INSERT INTO `stands` VALUES (9, 'Emperor', 'Emperor', 'Bound', 'Summoning a revolver with controllable bullets', 9);
INSERT INTO `stands` VALUES (10, 'Cream', 'Cream', 'Close-range', 'Devouring everything into an empty void dimension', 10);
INSERT INTO `stands` VALUES (11, 'Crazy Diamond', 'Shining Diamond', 'Close-range', 'Restoring objects and people to their original state', 11);
INSERT INTO `stands` VALUES (12, 'The Hand', 'The Hand', 'Close-range', 'Erasing space and matter with its right hand', 12);
INSERT INTO `stands` VALUES (13, 'Echoes', 'Reverb', 'Evolved (ACT)', 'Materializing sound effects and manipulating gravity', 13);
INSERT INTO `stands` VALUES (14, 'Heaven\'s Door', 'Heaven\'s Door', 'Close-range', 'Turning people into books and writing commands into them', 14);
INSERT INTO `stands` VALUES (15, 'Killer Queen', 'Deadly Queen', 'Close-range', 'Turning any object into a bomb and rewinding time', 15);
INSERT INTO `stands` VALUES (16, 'Harvest', 'Harvest', 'Colony', 'Collecting small objects via a swarm of tiny units', 16);
INSERT INTO `stands` VALUES (17, 'Red Hot Chili Pepper', 'Chili Pepper', 'Long-range', 'Traveling through electrical networks and absorbing electricity', 17);
INSERT INTO `stands` VALUES (18, 'Bad Company', 'Worse Company', 'Colony', 'Commanding a miniature army of soldiers, tanks, and helicopters', 18);
INSERT INTO `stands` VALUES (19, 'Gold Experience', 'Golden Wind', 'Close-range', 'Giving life to inanimate objects', 19);
INSERT INTO `stands` VALUES (20, 'Gold Experience Requiem', 'Golden Wind Requiem', 'Close-range', 'Reverting any actions and the opponent\'s willpower to zero', 20);
INSERT INTO `stands` VALUES (21, 'Sticky Fingers', 'Zipper Man', 'Close-range', 'Creating zippers on any surface', 21);
INSERT INTO `stands` VALUES (22, 'Sex Pistols', 'Six Bullets', 'Colony', 'Controlling the trajectory of bullets fired from a revolver', 22);
INSERT INTO `stands` VALUES (23, 'Aerosmith', 'Li\'l Bomber', 'Long-range', 'Piloting a miniature airplane with machine guns and radar', 23);
INSERT INTO `stands` VALUES (24, 'Moody Blues', 'Moody Jazz', 'Close-range', 'Replaying past events from a given location', 24);
INSERT INTO `stands` VALUES (25, 'Purple Haze', 'Purple Smoke', 'Close-range', 'Releasing a deadly tissue-eating virus from capsules', 25);
INSERT INTO `stands` VALUES (26, 'Spice Girl', 'Spicy Lady', 'Close-range', 'Softening any object and making it elastic', 26);
INSERT INTO `stands` VALUES (27, 'King Crimson', 'Emperor Crimson', 'Close-range', 'Erasing fragments of time while keeping only their results', 27);
INSERT INTO `stands` VALUES (28, 'Epitaph', 'Eulogy', 'Integrated', 'Predicting the future 10 seconds ahead', 28);
INSERT INTO `stands` VALUES (29, 'Metallica', 'Metallic', 'Colony', 'Manipulating iron in the surroundings and inside the opponent\'s blood', 29);
INSERT INTO `stands` VALUES (30, 'Stone Free', 'Stone Ocean', 'Close-range', 'Unraveling the user\'s body into durable strings', 30);
INSERT INTO `stands` VALUES (31, 'Kiss', 'Smack', 'Close-range', 'Duplicating objects using special stickers', 31);
INSERT INTO `stands` VALUES (32, 'Foo Fighters', 'F.F.', 'Colony', 'Controlling a plankton colony capable of healing wounds and shooting', 32);
INSERT INTO `stands` VALUES (33, 'Weather Report', 'Weather Forecast', 'Close-range', 'Controlling atmospheric phenomena and weather', 33);
INSERT INTO `stands` VALUES (34, 'Diver Down', 'Diver Drive', 'Close-range', 'Phasing into objects and restructuring them from within', 34);
INSERT INTO `stands` VALUES (35, 'Burning Down the House', 'Burning Down the House', 'Location-bound', 'Using ghost objects and a hidden ghost room', 35);
INSERT INTO `stands` VALUES (36, 'Whitesnake', 'Pale Snake', 'Long-range', 'Extracting memories and Stands from people in the form of discs', 36);
INSERT INTO `stands` VALUES (37, 'C-Moon', 'See Moon', 'Long-range', 'Inverting gravity around the user and turning objects inside out', 37);
INSERT INTO `stands` VALUES (38, 'Made in Heaven', 'Maiden Heaven', 'Close-range', 'Accelerating the flow of time across the entire universe', 38);
INSERT INTO `stands` VALUES (39, 'Tusk', 'Tusk', 'Evolved (ACT)', 'Firing spinning fingernails powered by the Golden Spin', 39);
INSERT INTO `stands` VALUES (40, 'Ball Breaker', 'Ball Breaker', 'Technique-bound', 'Piercing dimensional barriers with Golden Spin energy', 40);
INSERT INTO `stands` VALUES (41, 'Ticket to Ride', 'Ticket to Ride', 'Integrated', 'Attracting fortune and protecting the user from harm', 41);
INSERT INTO `stands` VALUES (42, 'Dirty Deeds Done Dirt Cheap', 'Filthy Acts at a Reasonable Price', 'Close-range', 'Traveling between parallel dimensions', 42);
INSERT INTO `stands` VALUES (43, 'Scary Monsters', 'Frightening Monsters', 'Integrated', 'Transforming into dinosaurs and infecting other living beings', 43);
INSERT INTO `stands` VALUES (44, 'Cream Starter', 'Cream Starter', 'Bound', 'Spraying flesh as an aerosol for healing or attacking', 44);

SET FOREIGN_KEY_CHECKS = 1;
