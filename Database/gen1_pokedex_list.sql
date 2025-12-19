-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 02, 2024 at 06:36 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pokedexdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `gen1_pokedex_list`
--

CREATE TABLE `gen1_pokedex_list` (
  `id` int(11) NOT NULL,
  `attack` double NOT NULL,
  `defense` double NOT NULL,
  `health` double NOT NULL,
  `height` double NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `short_description` varchar(255) NOT NULL,
  `signature_move` varchar(255) NOT NULL,
  `type1` varchar(50) NOT NULL,
  `type2` varchar(50) DEFAULT NULL,
  `weight` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gen1_pokedex_list`
--

INSERT INTO `gen1_pokedex_list` (`id`, `attack`, `defense`, `health`, `height`, `image`, `name`, `short_description`, `signature_move`, `type1`, `type2`, `weight`) VALUES
(1, 50, 49, 45, 0.7, 'Bulbasaur.png', 'Bulbasaur', 'Bulbasaur is a Grass/Poison-type Pokémon known for its plant bulb on its back, which grows into a large plant as it evolves.', 'Solar Beam', 'GRASS', 'POISON', 6.9),
(2, 62, 63, 60, 1, 'Ivysaur.png', 'Ivysaur', 'The evolved form of Bulbasaur, it grows larger and stronger.', 'Solar Beam', 'GRASS', 'POISON', 13),
(3, 82, 83, 80, 2, 'Venusaur.png', 'Venusaur', 'The final evolution of Bulbasaur, it becomes a powerful grass-type Pokémon.', 'Frenzy Plant', 'GRASS', 'POISON', 100),
(4, 52, 43, 39, 0.6, 'Charmander.png', 'Charmander', 'A Fire-type Pokémon known for the flame on its tail, indicating its health and emotions.', 'Flamethrower', 'FIRE', NULL, 8.5),
(5, 64, 58, 58, 1.1, 'Charmeleon.png', 'Charmeleon', 'The evolved form of Charmander, it has a much hotter flame and more aggressive demeanor.', 'Fire Fang', 'FIRE', NULL, 19),
(6, 84, 78, 78, 1.7, 'Charizard.png', 'Charizard', 'The final evolution of Charmander, a powerful Fire/Flying-type Pokémon with fiery breath.', 'Fire Blast', 'FIRE', 'FLYING', 90.5),
(7, 48, 65, 44, 0.5, 'Squirtle.png', 'Squirtle', 'A Water-type Pokémon often found near water sources, it is the first stage of the Squirtle line.', 'Hydro Pump', 'WATER', NULL, 9),
(8, 63, 80, 59, 1, 'Wartortle.png', 'Wartortle', 'The evolved form of Squirtle, it has a tail with a fluffy fur and more developed water cannons.', 'Bubble Beam', 'WATER', NULL, 22.5),
(9, 83, 100, 79, 1.6, 'Blastoise.png', 'Blastoise', 'The final evolution of Squirtle, it is a Water-type Pokémon with powerful water cannons on its shell.', 'Hydro Cannon', 'WATER', NULL, 85.5),
(10, 30, 35, 45, 0.3, 'Caterpie.png', 'Caterpie', 'A Bug-type Pokémon often found in forests, it evolves into Metapod.', 'Bug Bite', 'BUG', NULL, 2.9),
(11, 20, 55, 50, 0.7, 'Metapod.png', 'Metapod', 'The evolved form of Caterpie, it has a tough shell and is known for its ability to harden.', 'Harden', 'BUG', NULL, 9.9),
(12, 45, 50, 60, 1.1, 'Butterfree.png', 'Butterfree', 'The final evolution of Caterpie, it is a Bug/Flying-type Pokémon known for its graceful flight.', 'Silver Wind', 'BUG', 'FLYING', 32),
(13, 35, 30, 40, 0.3, 'Weedle.png', 'Weedle', 'A Bug/Poison-type Pokémon often found in forests, it evolves into Kakuna.', 'Poison Sting', 'BUG', 'POISON', 3.2),
(14, 25, 50, 45, 0.6, 'Kakuna.png', 'Kakuna', 'The evolved form of Weedle, it has a tough shell and prepares to evolve into Beedrill.', 'Harden', 'BUG', 'POISON', 10),
(15, 90, 40, 65, 1, 'Beedrill.png', 'Beedrill', 'The final evolution of Weedle, it is a Bug/Poison-type Pokémon known for its sharp stingers.', 'Twineedle', 'BUG', 'POISON', 29.5),
(16, 45, 40, 40, 0.3, 'Pidgey.png', 'Pidgey', 'A Normal/Flying-type Pokémon known for its gentle nature and agile flight.', 'Gust', 'NORMAL', 'FLYING', 1.8),
(17, 60, 55, 63, 1.1, 'Pidgeotto.png', 'Pidgeotto', 'The evolved form of Pidgey, it is a larger and more adept at flying.', 'Wing Attack', 'NORMAL', 'FLYING', 30),
(18, 80, 75, 83, 1.5, 'Pidgeot.png', 'Pidgeot', 'The final evolution of Pidgey, it is a majestic bird Pokémon known for its powerful wings.', 'Hurricane', 'NORMAL', 'FLYING', 39.5),
(19, 56, 35, 30, 0.3, 'Rattata.png', 'Rattata', 'A Normal-type Pokémon known for its quick speed and sharp teeth.', 'Quick Attack', 'NORMAL', NULL, 3.5),
(20, 81, 60, 55, 0.7, 'Raticate.png', 'Raticate', 'The evolved form of Rattata, it has a strong bite and sharp claws.', 'Hyper Fang', 'NORMAL', NULL, 18.5),
(21, 60, 30, 40, 0.3, 'Spearow.png', 'Spearow', 'A Normal/Flying-type Pokémon known for its sharp beak and keen eyesight.', 'Drill Peck', 'NORMAL', 'FLYING', 2),
(22, 90, 65, 65, 1.2, 'Fearow.png', 'Fearow', 'The evolved form of Spearow, it has a long neck and powerful wings for fast flight.', 'Sky Attack', 'NORMAL', 'FLYING', 38),
(23, 60, 44, 35, 2, 'Ekans.png', 'Ekans', 'A Poison-type Pokémon known for its ability to coil and constrict its prey.', 'Poison Fang', 'POISON', NULL, 6.9),
(24, 85, 69, 60, 3.5, 'Arbok.png', 'Arbok', 'The evolved form of Ekans, it has intimidating patterns on its body and a powerful venomous bite.', 'Gunk Shot', 'POISON', NULL, 65),
(25, 55, 40, 35, 0.4, 'Pikachu.png', 'Pikachu', 'An Electric-type Pokémon known for its ability to generate electricity and its iconic thunderbolt-shaped tail.', 'Thunderbolt', 'ELECTRIC', NULL, 6),
(26, 90, 55, 60, 0.8, 'Raichu.png', 'Raichu', 'The evolved form of Pikachu, it has stronger electrical powers and a more robust physique.', 'Volt Tackle', 'ELECTRIC', NULL, 30),
(28, 75, 85, 50, 0.6, 'Sandshrew.png', 'Sandshrew', 'A Ground-type Pokémon known for its tough claws and ability to curl into a ball.', 'Sand Attack', 'GROUND', NULL, 12),
(29, 100, 110, 75, 1, 'Sandslash.png', 'Sandslash', 'The evolved form of Sandshrew, it has large claws and is highly skilled in digging.', 'Earthquake', 'GROUND', NULL, 29.5),
(30, 47, 52, 55, 0.4, 'NidoranF.png', 'Nidoran♀', 'A Poison-type Pokémon known for its cautious nature and sharp barbs.', 'Poison Sting', 'POISON', NULL, 7),
(31, 62, 67, 70, 0.8, 'Nidorina.png', 'Nidorina', 'The evolved form of Nidoran♀, it is more cautious and protective.', 'Double Kick', 'POISON', NULL, 20),
(32, 92, 87, 90, 1.3, 'Nidoqueen.png', 'Nidoqueen', 'The final evolution of Nidoran♀, it is a powerful Poison/Ground-type Pokémon known for its protective nature.', 'Earth Power', 'POISON', 'GROUND', 60),
(33, 57, 40, 46, 0.5, 'NidoranM.png', 'Nidoran♂', 'A Poison-type Pokémon known for its aggressive nature and sharp horn.', 'Peck', 'POISON', NULL, 9),
(34, 72, 57, 61, 0.9, 'Nidorino.png', 'Nidorino', 'The evolved form of Nidoran♂, it has a larger horn and more aggressive demeanor.', 'Horn Attack', 'POISON', NULL, 19.5),
(35, 102, 77, 81, 1.4, 'Nidoking.png', 'Nidoking', 'The final evolution of Nidoran♂, it is a powerful Poison/Ground-type Pokémon known for its imposing presence.', 'Megahorn', 'POISON', 'GROUND', 62),
(36, 45, 48, 70, 0.6, 'Clefairy.png', 'Clefairy', 'A Fairy-type Pokémon known for its playful nature and affinity for moonlight.', 'Moonblast', 'FAIRY', NULL, 7.5),
(37, 70, 73, 95, 1.3, 'Clefable.png', 'Clefable', 'The evolved form of Clefairy, it is a gentle Fairy-type Pokémon known for its dancing and moonlight connection.', 'Meteor Mash', 'FAIRY', NULL, 40),
(38, 41, 40, 38, 0.6, 'Vulpix.png', 'Vulpix', 'A Fire-type Pokémon known for its beautiful fur and ability to control fire.', 'Flamethrower', 'FIRE', NULL, 9.9),
(39, 76, 75, 73, 1.1, 'Ninetales.png', 'Ninetales', 'The evolved form of Vulpix, it has mystical powers and a graceful appearance.', 'Extrasensory', 'FIRE', NULL, 19.9),
(40, 45, 20, 115, 0.5, 'Jigglypuff.png', 'Jigglypuff', 'A Normal/Fairy-type Pokémon known for its ability to lull opponents to sleep with its song.', 'Sing', 'NORMAL', 'FAIRY', 5.5),
(41, 70, 45, 140, 1, 'Wigglytuff.png', 'Wigglytuff', 'The evolved form of Jigglypuff, it has a larger body and powerful vocal abilities.', 'Dazzling Gleam', 'NORMAL', 'FAIRY', 12),
(42, 45, 35, 40, 0.8, 'Zubat.png', 'Zubat', 'A Poison/Flying-type Pokémon known for flying silently and using echolocation.', 'Air Cutter', 'POISON', 'FLYING', 7.5),
(43, 80, 70, 75, 1.6, 'Golbat.png', 'Golbat', 'The evolved form of Zubat, it has large wings and emits ultrasonic waves to attack.', 'Venoshock', 'POISON', 'FLYING', 55),
(44, 50, 55, 45, 0.5, 'Oddish.png', 'Oddish', 'A Grass/Poison-type Pokémon known for its nocturnal habits and soothing aroma.', 'Absorb', 'GRASS', 'POISON', 5.4),
(45, 65, 70, 60, 0.8, 'Gloom.png', 'Gloom', 'The evolved form of Oddish, it emits a foul odor and is known for its droopy appearance.', 'Acid Spray', 'GRASS', 'POISON', 8.6),
(46, 80, 85, 75, 1.2, 'Vileplume.png', 'Vileplume', 'The final evolution of Oddish, it has large petals and releases toxic pollen.', 'Petal Blizzard', 'GRASS', 'POISON', 18.6),
(47, 70, 55, 35, 0.3, 'Paras.png', 'Paras', 'A Bug/Grass-type Pokémon known for its mushroom that grows on its back.', 'Leech Life', 'BUG', 'GRASS', 5.4),
(48, 95, 80, 60, 1, 'Parasect.png', 'Parasect', 'The evolved form of Paras, it is controlled by the mushroom on its back and is very aggressive.', 'X-Scissor', 'BUG', 'GRASS', 29.5),
(49, 55, 50, 60, 1, 'Venonat.png', 'Venonat', 'A Bug/Poison-type Pokémon known for its large eyes and ability to release poisonous scales.', 'Bug Buzz', 'BUG', 'POISON', 30),
(50, 65, 60, 70, 1.5, 'Venomoth.png', 'Venomoth', 'The evolved form of Venonat, it has wings that release a fine dust of poisonous scales.', 'Psybeam', 'BUG', 'POISON', 12.5),
(51, 55, 25, 10, 0.2, 'Diglett.png', 'Diglett', 'A Ground-type Pokémon known for burrowing underground at high speeds.', 'Earth Power', 'GROUND', NULL, 0.8),
(52, 100, 50, 35, 0.7, 'Dugtrio.png', 'Dugtrio', 'The evolved form of Diglett, it consists of three Diglett-like Pokémon sharing a single body.', 'Earthquake', 'GROUND', NULL, 33.3),
(53, 45, 35, 40, 0.4, 'Meowth.png', 'Meowth', 'A Normal-type Pokémon known for its cunning and ability to pick up and collect coins.', 'Pay Day', 'NORMAL', NULL, 4.2),
(54, 70, 60, 65, 1, 'Persian.png', 'Persian', 'The evolved form of Meowth, it is known for its elegant movements and keen senses.', 'Slash', 'NORMAL', NULL, 32),
(55, 52, 48, 50, 0.8, 'Psyduck.png', 'Psyduck', 'A Water-type Pokémon known for its constant headaches and psychic abilities.', 'Water Pulse', 'WATER', NULL, 19.6),
(56, 82, 78, 80, 1.7, 'Golduck.png', 'Golduck', 'The evolved form of Psyduck, it has strong psychic abilities and excels in swimming.', 'Hydro Pump', 'WATER', NULL, 76.6),
(57, 80, 35, 40, 0.5, 'Mankey.png', 'Mankey', 'A Fighting-type Pokémon known for its short temper and powerful punches.', 'Karate Chop', 'FIGHTING', NULL, 28),
(58, 105, 60, 65, 1, 'Primeape.png', 'Primeape', 'The evolved form of Mankey, it is extremely quick to anger and fiercely competitive.', 'Close Combat', 'FIGHTING', NULL, 32),
(59, 70, 45, 55, 0.7, 'Growlithe.png', 'Growlithe', 'A Fire-type Pokémon known for its loyalty and keen sense of smell.', 'Flamethrower', 'FIRE', NULL, 19),
(60, 110, 80, 90, 1.9, 'Arcanine.png', 'Arcanine', 'The evolved form of Growlithe, it is a majestic Fire-type Pokémon known for its speed and bravery.', 'Extreme Speed', 'FIRE', NULL, 155),
(61, 50, 40, 40, 0.6, 'Poliwag.png', 'Poliwag', 'A Water-type Pokémon known for the spiral pattern on its belly and its swimming ability.', 'Bubble', 'WATER', NULL, 12.4),
(62, 65, 65, 65, 1, 'Poliwhirl.png', 'Poliwhirl', 'The evolved form of Poliwag, it is known for its ability to live on both land and water.', 'Water Gun', 'WATER', NULL, 20),
(63, 85, 95, 90, 1.3, 'Poliwrath.png', 'Poliwrath', 'The final evolution of Poliwag, it is a Water/Fighting-type Pokémon known for its powerful punches.', 'Hydro Pump', 'WATER', 'FIGHTING', 54),
(64, 20, 15, 25, 0.9, 'Abra.png', 'Abra', 'A Psychic-type Pokémon known for its ability to teleport away from danger.', 'Teleport', 'PSYCHIC', NULL, 19.5),
(65, 35, 30, 40, 1.3, 'Kadabra.png', 'Kadabra', 'The evolved form of Abra, it has a highly developed brain that allows it to use powerful psychic abilities.', 'Psybeam', 'PSYCHIC', NULL, 56.5),
(66, 50, 45, 55, 1.5, 'Alakazam.png', 'Alakazam', 'The final evolution of Abra, it has an IQ exceeding 5000 and is known for its immense psychic powers.', 'Psychic', 'PSYCHIC', NULL, 48),
(67, 80, 50, 70, 0.8, 'Machop.png', 'Machop', 'A Fighting-type Pokémon known for its muscular physique and powerful punches.', 'Low Kick', 'FIGHTING', NULL, 19.5),
(68, 100, 70, 80, 1.5, 'Machoke.png', 'Machoke', 'The evolved form of Machop, it has incredible strength and is able to lift large boulders.', 'Karate Chop', 'FIGHTING', NULL, 70.5),
(69, 130, 80, 90, 1.6, 'Machamp.png', 'Machamp', 'The final evolution of Machop, it is known for its four powerful arms and impressive fighting skills.', 'Dynamic Punch', 'FIGHTING', NULL, 130),
(70, 75, 35, 50, 0.7, 'Bellsprout.png', 'Bellsprout', 'A Grass/Poison-type Pokémon known for its bell-shaped body and strong vine-like arms.', 'Vine Whip', 'GRASS', 'POISON', 4),
(71, 90, 50, 65, 1, 'Weepinbell.png', 'Weepinbell', 'The evolved form of Bellsprout, it has sharp leaves that can slice through thick trees.', 'Razor Leaf', 'GRASS', 'POISON', 6.4),
(72, 105, 65, 80, 1.7, 'Victreebel.png', 'Victreebel', 'The final evolution of Bellsprout, it has large, sharp leaves and emits a sweet-smelling fragrance to attract prey.', 'Leaf Blade', 'GRASS', 'POISON', 15.5),
(73, 40, 35, 40, 0.9, 'Tentacool.png', 'Tentacool', 'A Water/Poison-type Pokémon known for its gelatinous body and ability to sting with poisonous tentacles.', 'Bubble Beam', 'WATER', 'POISON', 45.5),
(74, 70, 65, 80, 1.6, 'Tentacruel.png', 'Tentacruel', 'The evolved form of Tentacool, it has large, powerful tentacles and can trap prey with its toxic spikes.', 'Hydro Pump', 'WATER', 'POISON', 55),
(75, 80, 100, 40, 0.4, 'Geodude.png', 'Geodude', 'A Rock/Ground-type Pokémon known for its rocky body and ability to withstand tough physical blows.', 'Rock Throw', 'ROCK', 'GROUND', 20),
(76, 95, 115, 55, 1, 'Graveler.png', 'Graveler', 'The evolved form of Geodude, it rolls down mountains, leaving grooves in its wake.', 'Magnitude', 'ROCK', 'GROUND', 105),
(77, 120, 130, 80, 1.4, 'Golem.png', 'Golem', 'The final evolution of Geodude, it is known for its incredibly hard and durable rock shell.', 'Stone Edge', 'ROCK', 'GROUND', 300),
(78, 85, 55, 50, 1, 'Ponyta.png', 'Ponyta', 'A Fire-type Pokémon known for its fiery mane and incredible speed.', 'Flame Charge', 'FIRE', NULL, 30),
(79, 100, 70, 65, 1.7, 'Rapidash.png', 'Rapidash', 'The evolved form of Ponyta, it is known for its impressive speed and agility when running.', 'Fire Blast', 'FIRE', NULL, 95),
(80, 65, 65, 90, 1.2, 'Slowpoke.png', 'Slowpoke', 'A Water/Psychic-type Pokémon known for its sluggish demeanor and spaced-out expression.', 'Water Gun', 'WATER', 'PSYCHIC', 36),
(81, 75, 110, 95, 1.6, 'Slowbro.png', 'Slowbro', 'The evolved form of Slowpoke, it gains incredible psychic powers when its Shellder evolves into a shelter on its tail.', 'Psychic', 'WATER', 'PSYCHIC', 78.5),
(82, 35, 70, 25, 0.3, 'Magnemite.png', 'Magnemite', 'An Electric/Steel-type Pokémon known for its ability to generate magnetic fields.', 'Thunder Shock', 'ELECTRIC', 'STEEL', 6),
(83, 60, 95, 50, 1, 'Magneton.png', 'Magneton', 'The evolved form of Magnemite, it consists of three Magnemite linked together by strong magnetic forces.', 'Flash Cannon', 'ELECTRIC', 'STEEL', 60),
(84, 65, 55, 52, 0.8, 'Farfetch\'d.png', 'Farfetch\'d', 'A Normal/Flying-type Pokémon known for wielding a stalk of leek like a sword.', 'Leaf Blade', 'NORMAL', 'FLYING', 15),
(85, 85, 45, 35, 1.4, 'Doduo.png', 'Doduo', 'A Normal/Flying-type Pokémon known for its two heads that are constantly bickering.', 'Drill Peck', 'NORMAL', 'FLYING', 39.2),
(86, 110, 70, 60, 1.8, 'Dodrio.png', 'Dodrio', 'The evolved form of Doduo, it has three heads that work together to spot and attack prey.', 'Tri Attack', 'NORMAL', 'FLYING', 85.2),
(87, 45, 55, 65, 1.1, 'Seel.png', 'Seel', 'A Water-type Pokémon known for its streamlined body and ability to swim gracefully.', 'Aqua Jet', 'WATER', NULL, 90),
(88, 70, 80, 90, 1.7, 'Dewgong.png', 'Dewgong', 'The evolved form of Seel, it has a streamlined body and is capable of swimming long distances in freezing waters.', 'Ice Beam', 'WATER', 'ICE', 120),
(89, 80, 50, 80, 0.9, 'Grimer.png', 'Grimer', 'A Poison-type Pokémon known for its sticky, mucky body that can dissolve anything.', 'Sludge Bomb', 'POISON', NULL, 30),
(90, 105, 75, 105, 1.2, 'Muk.png', 'Muk', 'The evolved form of Grimer, it has a powerful stench and is known for its toxic sludge.', 'Gunk Shot', 'POISON', NULL, 30),
(91, 65, 100, 30, 0.3, 'Shellder.png', 'Shellder', 'A Water-type Pokémon known for its shell that clamps down tightly on prey.', 'Icicle Spear', 'WATER', NULL, 4),
(92, 95, 180, 50, 1.5, 'Cloyster.png', 'Cloyster', 'The evolved form of Shellder, it is known for its hard shell and powerful defensive capabilities.', 'Ice Shard', 'WATER', 'ICE', 132.5),
(93, 35, 30, 30, 1.3, 'Gastly.png', 'Gastly', 'A Ghost/Poison-type Pokémon known for its ability to envelop prey in a poisonous gas.', 'Shadow Ball', 'GHOST', 'POISON', 0.1),
(94, 50, 45, 45, 1.6, 'Haunter.png', 'Haunter', 'The evolved form of Gastly, it is a mischievous Pokémon that enjoys scaring people.', 'Sludge Bomb', 'GHOST', 'POISON', 0.1),
(95, 65, 60, 60, 1.5, 'Gengar.png', 'Gengar', 'The final evolution of Gastly, it is known for its mischievous pranks and ability to curse its enemies.', 'Shadow Ball', 'GHOST', 'POISON', 40.5),
(96, 45, 160, 35, 8.8, 'Onix.png', 'Onix', 'A Rock/Ground-type Pokémon known for its enormous size and incredible strength.', 'Rock Slide', 'ROCK', 'GROUND', 210),
(97, 48, 45, 60, 1, 'Drowzee.png', 'Drowzee', 'A Psychic-type Pokémon known for its ability to put others to sleep and eat their dreams.', 'Psybeam', 'PSYCHIC', NULL, 32.4),
(98, 73, 70, 85, 1.6, 'Hypno.png', 'Hypno', 'The evolved form of Drowzee, it is known for its hypnotic powers and ability to manipulate dreams.', 'Dream Eater', 'PSYCHIC', NULL, 75.6),
(99, 105, 90, 30, 0.4, 'Krabby.png', 'Krabby', 'A Water-type Pokémon known for its pincers, which are powerful enough to crush rock.', 'Crabhammer', 'WATER', NULL, 6.5),
(100, 130, 115, 55, 1.3, 'Kingler.png', 'Kingler', 'The evolved form of Krabby, it has a large, powerful claw that can break through almost anything.', 'Guillotine', 'WATER', NULL, 60),
(101, 30, 50, 40, 0.5, 'Voltorb.png', 'Voltorb', 'An Electric-type Pokémon known for its spherical shape and ability to generate electricity.', 'Spark', 'ELECTRIC', NULL, 10.4),
(102, 50, 70, 60, 1.2, 'Electrode.png', 'Electrode', 'The evolved form of Voltorb, it is known for its explosive nature and ability to roll at high speeds.', 'Thunderbolt', 'ELECTRIC', NULL, 66.6),
(103, 40, 80, 60, 0.4, 'Exeggcute.png', 'Exeggcute', 'A Grass/Psychic-type Pokémon known for its six eggs that form a closely knit cluster.', 'Seed Bomb', 'GRASS', 'PSYCHIC', 2.5),
(104, 95, 85, 95, 2, 'Exeggutor.png', 'Exeggutor', 'The evolved form of Exeggcute, it has a tall, slender body and three heads that can exert psychic power.', 'Solar Beam', 'GRASS', 'PSYCHIC', 120),
(105, 50, 95, 50, 0.4, 'Cubone.png', 'Cubone', 'A Ground-type Pokémon known for wearing the skull of its deceased mother as a helmet.', 'Bone Club', 'GROUND', NULL, 6.5),
(106, 80, 110, 60, 1, 'Marowak.png', 'Marowak', 'The evolved form of Cubone, it wields bones as weapons and dances around opponents.', 'Bonemerang', 'GROUND', NULL, 45),
(107, 120, 53, 50, 1.5, 'Hitmonlee.png', 'Hitmonlee', 'A Fighting-type Pokémon known for its long, powerful legs that can deliver devastating kicks.', 'High Jump Kick', 'FIGHTING', NULL, 49.8),
(108, 105, 79, 50, 1.4, 'Hitmonchan.png', 'Hitmonchan', 'A Fighting-type Pokémon known for its punching prowess and ability to throw punches in lightning-fast volleys.', 'Mach Punch', 'FIGHTING', NULL, 50.2),
(109, 55, 75, 90, 1.2, 'Lickitung.png', 'Lickitung', 'A Normal-type Pokémon known for its long tongue, which it uses to lick everything it encounters.', 'Lick', 'NORMAL', NULL, 65.5),
(110, 65, 95, 40, 0.6, 'Koffing.png', 'Koffing', 'A Poison-type Pokémon known for emitting poisonous gases that can be fatal if inhaled.', 'Sludge Bomb', 'POISON', NULL, 1),
(111, 90, 120, 65, 1.2, 'Weezing.png', 'Weezing', 'The evolved form of Koffing, it emits toxic gases from the pores all over its body.', 'Sludge Bomb', 'POISON', NULL, 9.5),
(112, 85, 95, 80, 1, 'Rhyhorn.png', 'Rhyhorn', 'A Ground/Rock-type Pokémon known for its tough armor and powerful charge attacks.', 'Rock Slide', 'GROUND', 'ROCK', 115),
(113, 130, 120, 105, 1.9, 'Rhydon.png', 'Rhydon', 'The evolved form of Rhyhorn, it has a drill-like horn capable of smashing through boulders.', 'Earthquake', 'GROUND', 'ROCK', 120),
(114, 5, 5, 250, 1.1, 'Chansey.png', 'Chansey', 'A Normal-type Pokémon known for its extremely high health and nurturing personality.', 'Soft-Boiled', 'NORMAL', NULL, 34.6),
(116, 55, 115, 65, 1, 'Tangela.png', 'Tangela', 'A Grass-type Pokémon known for its tangled vines that are difficult to break.', 'Vine Whip', 'GRASS', NULL, 35),
(117, 95, 80, 105, 2.2, 'Kangaskhan.png', 'Kangaskhan', 'A Normal-type Pokémon known for its protective instincts, particularly towards its young in its pouch.', 'Dizzy Punch', 'NORMAL', NULL, 80),
(118, 40, 70, 30, 0.4, 'Horsea.png', 'Horsea', 'A Water-type Pokémon known for its ability to shoot down prey with high-pressure water jets.', 'Bubble', 'WATER', NULL, 8),
(119, 65, 95, 55, 1.2, 'Seadra.png', 'Seadra', 'The evolved form of Horsea, it has a sturdy tail that it uses like a whip to attack enemies.', 'Hydro Pump', 'WATER', NULL, 25),
(120, 67, 60, 45, 0.6, 'Goldeen.png', 'Goldeen', 'A Water-type Pokémon known for its long, pointed horn that it uses to detect the presence of underwater currents.', 'Peck', 'WATER', NULL, 15),
(121, 92, 65, 80, 1.3, 'Seaking.png', 'Seaking', 'The evolved form of Goldeen, it is known for its powerful leaps and ability to swim upstream.', 'Waterfall', 'WATER', NULL, 39),
(122, 45, 55, 30, 0.8, 'Staryu.png', 'Staryu', 'A Water-type Pokémon known for its core that glows brightly and can regenerate if it is ever split apart.', 'Swift', 'WATER', NULL, 34.5),
(123, 75, 85, 60, 1.1, 'Starmie.png', 'Starmie', 'The evolved form of Staryu, it is known for its powerful psychic abilities and swift movements.', 'Psychic', 'WATER', 'PSYCHIC', 80),
(124, 45, 65, 40, 1.3, 'Mr. Mime.png', 'Mr. Mime', 'A Psychic/Fairy-type Pokémon known for its ability to create invisible walls and mimic others.', 'Mimic', 'PSYCHIC', 'FAIRY', 54.5),
(125, 110, 80, 70, 1.5, 'Scyther.png', 'Scyther', 'A Bug/Flying-type Pokémon known for its incredible speed and scythes for arms that can slice through anything.', 'X-Scissor', 'BUG', 'FLYING', 56),
(126, 50, 35, 65, 1.4, 'Jynx.png', 'Jynx', 'An Ice/Psychic-type Pokémon known for its graceful movements and ability to create illusions with its cryokinetic powers.', 'Blizzard', 'ICE', 'PSYCHIC', 40.6),
(127, 83, 57, 65, 1.1, 'Electabuzz.png', 'Electabuzz', 'An Electric-type Pokémon known for its ability to create powerful electrical storms with its fists.', 'Thunder Punch', 'ELECTRIC', NULL, 30),
(128, 95, 57, 65, 1.3, 'Magmar.png', 'Magmar', 'A Fire-type Pokémon known for its fiery punches that can burn opponents to a crisp.', 'Fire Punch', 'FIRE', NULL, 44.5),
(129, 125, 100, 65, 1.5, 'Pinsir.png', 'Pinsir', 'A Bug-type Pokémon known for its powerful pincers that can crush almost anything.', 'X-Scissor', 'BUG', NULL, 55),
(130, 100, 95, 75, 1.4, 'Tauros.png', 'Tauros', 'A Normal-type Pokémon known for its wild nature and powerful charges.', 'Thrash', 'NORMAL', NULL, 88.4),
(131, 10, 55, 20, 0.9, 'Magikarp.png', 'Magikarp', 'A Water-type Pokémon known for its utter helplessness and inability to swim against even the weakest currents.', 'Splash', 'WATER', NULL, 10),
(132, 125, 79, 95, 6.5, 'Gyarados.png', 'Gyarados', 'The evolved form of Magikarp, it becomes a powerful Water/Flying-type Pokémon known for its rage and destructive power.', 'Hydro Pump', 'WATER', 'FLYING', 235),
(133, 85, 80, 130, 2.5, 'Lapras.png', 'Lapras', 'A Water/Ice-type Pokémon known for its gentle nature and ability to ferry people across bodies of water.', 'Ice Beam', 'WATER', 'ICE', 220),
(134, 48, 48, 48, 0.3, 'Ditto.png', 'Ditto', 'A Normal-type Pokémon known for its ability to mimic any opponent perfectly.', 'Transform', 'NORMAL', NULL, 4),
(135, 55, 50, 55, 0.3, 'Eevee.png', 'Eevee', 'A Normal-type Pokémon known for its ability to evolve into many different forms based on various conditions.', 'Swift', 'NORMAL', NULL, 6.5),
(136, 65, 60, 130, 1, 'Vaporeon.png', 'Vaporeon', 'One of Eevee\'s evolutions, it is a Water-type Pokémon known for its ability to melt into water and breathe.', 'Hydro Pump', 'WATER', NULL, 29),
(137, 65, 60, 65, 0.8, 'Jolteon.png', 'Jolteon', 'One of Eevee\'s evolutions, it is an Electric-type Pokémon known for its ability to generate electric charges and release them into the air.', 'Thunderbolt', 'ELECTRIC', NULL, 24.5),
(138, 130, 60, 65, 0.9, 'Flareon.png', 'Flareon', 'One of Eevee\'s evolutions, it is a Fire-type Pokémon known for its fiery fur and ability to control flames.', 'Fire Blast', 'FIRE', NULL, 25),
(139, 60, 70, 65, 0.8, 'Porygon.png', 'Porygon', 'A Normal-type Pokémon known for its ability to change its form to adapt to any environment.', 'Tri Attack', 'NORMAL', NULL, 36.5),
(140, 40, 100, 35, 0.4, 'Omanyte.png', 'Omanyte', 'A Rock/Water-type Pokémon known for its helix-shaped shell and ability to revive from ancient fossils.', 'Water Gun', 'ROCK', 'WATER', 7.5),
(141, 60, 125, 70, 1, 'Omastar.png', 'Omastar', 'The evolved form of Omanyte, it has a spiral shell and is known for its ability to shoot down prey from a distance with its tentacles.', 'Hydro Pump', 'ROCK', 'WATER', 35),
(142, 80, 90, 30, 0.5, 'Kabuto.png', 'Kabuto', 'A Rock/Water-type Pokémon known for its sturdy shell and ability to swim swiftly in water.', 'Scratch', 'ROCK', 'WATER', 11.5),
(143, 115, 105, 60, 1.3, 'Kabutops.png', 'Kabutops', 'The evolved form of Kabuto, it has sharp claws and is known for its swift attacks.', 'Slash', 'ROCK', 'WATER', 40.5),
(144, 105, 65, 80, 1.8, 'Aerodactyl.png', 'Aerodactyl', 'A Rock/Flying-type Pokémon known for its ability to fly and swift attacks using its sharp fangs.', 'Rock Slide', 'ROCK', 'FLYING', 59),
(145, 110, 65, 160, 2.1, 'Snorlax.png', 'Snorlax', 'A Normal-type Pokémon known for its enormous size and insatiable appetite for food.', 'Body Slam', 'NORMAL', NULL, 460),
(146, 85, 100, 90, 1.7, 'Articuno.png', 'Articuno', 'An Ice/Flying-type Legendary Pokémon known for its elegance and ability to create blizzards.', 'Blizzard', 'ICE', 'FLYING', 55.4),
(147, 90, 85, 90, 1.6, 'Zapdos.png', 'Zapdos', 'An Electric/Flying-type Legendary Pokémon known for its lightning-fast speed and powerful electric attacks.', 'Thunderbolt', 'ELECTRIC', 'FLYING', 52.6),
(148, 100, 90, 90, 2, 'Moltres.png', 'Moltres', 'A Fire/Flying-type Legendary Pokémon known for its fiery wings and ability to create infernos.', 'Fire Blast', 'FIRE', 'FLYING', 60),
(149, 64, 45, 41, 1.8, 'Dratini.png', 'Dratini', 'A Dragon-type Pokémon known for its small, yet powerful body and ability to summon whirlwinds.', 'Twister', 'DRAGON', NULL, 3.3),
(150, 84, 65, 61, 4, 'Dragonair.png', 'Dragonair', 'The evolved form of Dratini, it is a Dragon-type Pokémon known for its elegant movements and ability to control weather.', 'Dragon Rage', 'DRAGON', NULL, 16.5),
(151, 134, 95, 91, 2.2, 'Dragonite.png', 'Dragonite', 'The final evolved form of Dratini, it is a Dragon/Flying-type Pokémon known for its friendly disposition and incredible strength.', 'Hyper Beam', 'DRAGON', 'FLYING', 210),
(152, 110, 90, 106, 2, 'Mewtwo.png', 'Mewtwo', 'A Psychic-type Legendary Pokémon known for its immense psychic abilities and fierce power.', 'Psystrike', 'PSYCHIC', NULL, 122),
(153, 100, 100, 100, 0.4, 'Mew.png', 'Mew', 'A Psychic-type Mythical Pokémon believed to possess the genetic composition of all Pokémon.', 'Psychic', 'PSYCHIC', NULL, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `gen1_pokedex_list`
--
ALTER TABLE `gen1_pokedex_list`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKkkm9upacwu04nt1cgy05k8tb` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `gen1_pokedex_list`
--
ALTER TABLE `gen1_pokedex_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
