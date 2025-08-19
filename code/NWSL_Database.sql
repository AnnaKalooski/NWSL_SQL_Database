-- NWSL Database SQL Code

CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    stadium_name VARCHAR(50)
);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    position VARCHAR(20),
    birthdate DATE,
    nationality VARCHAR(30),
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

CREATE TABLE Player_Stats (
    stat_id INT PRIMARY KEY,
    player_id INT,
    season INT,
    matches_played INT,
    goals INT,
    assists INT,
    yellow_cards INT,
    red_cards INT,
    fouls_committed INT,
    tackles_won INT,
    aerial_duels_won INT,
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

-- Insert Teams
INSERT INTO Teams VALUES
(1, 'Portland Thorns FC', 'Portland', 'Providence Park'),
(2, 'San Diego Wave FC', 'San Diego', 'Snapdragon Stadium'),
(3, 'Chicago Red Stars', 'Chicago', 'SeatGeek Stadium'),
(4, 'OL Reign', 'Seattle', 'Lumen Field');

-- Insert Players
INSERT INTO Players VALUES
(1, 'Sophia', 'Smith', 'Forward', '2000-08-10', 'USA', 1),
(2, 'Naomi', 'Girma', 'Defender', '2000-06-14', 'USA', 2),
(3, 'Mallory', 'Swanson', 'Forward', '1998-04-04', 'USA', 3),
(4, 'Crystal', 'Dunn', 'Midfielder', '1992-07-03', 'USA', 1),
(5, 'Alex', 'Morgan', 'Forward', '1989-07-02', 'USA', 2),
(6, 'Alyssa', 'Naeher', 'Goalkeeper', '1988-04-20', 'USA', 3),
(7, 'Becky', 'Sauerbrunn', 'Defender', '1985-06-06', 'USA', 1),
(8, 'Kailen', 'Sheridan', 'Goalkeeper', '1995-07-16', 'Canada', 2),
(9, 'Casey', 'Krueger', 'Defender', '1990-08-23', 'USA', 3),
(10, 'Sam', 'Coffey', 'Midfielder', '1999-12-31', 'USA', 1),
(11, 'Rose', 'Lavelle', 'Midfielder', '1995-05-14', 'USA', 4),
(12, 'Jess', 'Fishlock', 'Midfielder', '1987-01-14', 'Wales', 4),
(13, 'Alana', 'Cook', 'Defender', '1997-04-11', 'USA', 4);

-- Insert Player_Stats
INSERT INTO Player_Stats VALUES
(1, 1, 2022, 20, 14, 5, 1, 0, 15, 22, 10),
(2, 1, 2023, 18, 11, 6, 2, 0, 18, 25, 12),
(3, 2, 2022, 22, 1, 2, 3, 0, 12, 40, 18),
(4, 2, 2023, 23, 0, 1, 2, 1, 10, 42, 20),
(5, 3, 2022, 21, 12, 3, 2, 0, 14, 24, 8),
(6, 3, 2023, 20, 9, 4, 1, 0, 16, 28, 9),
(7, 4, 2022, 19, 5, 7, 1, 0, 11, 30, 14),
(8, 4, 2023, 21, 4, 6, 2, 0, 13, 29, 11),
(9, 5, 2022, 22, 10, 5, 1, 0, 17, 27, 10),
(10, 5, 2023, 20, 8, 6, 3, 1, 20, 30, 12),
(11, 6, 2022, 22, 0, 0, 0, 0, 2, 0, 0),
(12, 6, 2023, 22, 0, 0, 0, 0, 3, 0, 0),
(13, 7, 2022, 20, 0, 1, 2, 0, 9, 35, 15),
(14, 7, 2023, 19, 0, 0, 1, 0, 7, 34, 16),
(15, 8, 2022, 22, 0, 0, 0, 0, 2, 0, 0),
(16, 8, 2023, 22, 0, 0, 0, 0, 2, 0, 0),
(17, 9, 2022, 21, 0, 1, 1, 0, 8, 32, 14),
(18, 9, 2023, 21, 1, 1, 1, 0, 7, 31, 13),
(19, 10, 2022, 18, 2, 4, 1, 0, 10, 28, 10),
(20, 10, 2023, 20, 3, 5, 1, 0, 9, 30, 11),
(41, 11, 2022, 17, 3, 5, 1, 0, 11, 25, 9),
(42, 11, 2023, 18, 4, 6, 1, 0, 12, 26, 10),
(43, 12, 2022, 20, 5, 4, 2, 0, 10, 27, 11),
(44, 12, 2023, 19, 6, 3, 1, 0, 11, 28, 12),
(45, 13, 2022, 21, 0, 2, 2, 0, 9, 33, 15),
(46, 13, 2023, 22, 0, 1, 3, 0, 8, 34, 16);

SELECT * FROM Teams;
SELECT * FROM Players;
SELECT * FROM Player_Stats;

-- 1. Find all players on Portland Thorns FC
SELECT first_name, last_name
FROM Players
WHERE team_id = 1;

-- 2. Find players born after 1995
SELECT first_name, last_name, birthdate
FROM Players
WHERE birthdate > '1995-12-31';

-- 3. Count the number of players on each team
SELECT t.team_id, t.team_name, 
COUNT(p.player_id) AS player_count
FROM Teams t
JOIN Players p ON t.team_id = p.team_id
GROUP BY t.team_id, t.team_name;

-- 4. Find player stats for 2023 where goals > 5
SELECT p.first_name, p.last_name, ps.goals
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.season = 2023 AND ps.goals > 5;

-- 5. Find total matches played by each player across all seasons
SELECT p.first_name, p.last_name, SUM(ps.matches_played) AS total_matches
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
GROUP BY p.player_id;

-- 6. Find players who committed at least 10 fouls in any season
SELECT DISTINCT p.first_name, p.last_name
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.fouls_committed >= 20;

-- 7. Find all midfielders on OL Reign
SELECT first_name, last_name
FROM Players
WHERE position = 'Midfielder' AND team_id = 4;

-- 8. Find average tackles per team in 2023
SELECT t.team_name, AVG(ps.tackles_won) AS avg_tackles
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
JOIN Teams t ON p.team_id = t.team_id
WHERE ps.season = 2023
GROUP BY t.team_name;

-- 9. Find players who have never scored a goal
SELECT first_name, last_name
FROM Players p
WHERE NOT EXISTS (
  SELECT 1
  FROM Player_Stats ps
  WHERE ps.player_id = p.player_id AND ps.goals > 0
);

-- 10. Find the team with the most yellow cards in 2022
SELECT t.team_name, SUM(ps.yellow_cards) AS total_yellows
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
JOIN Teams t ON p.team_id = t.team_id
WHERE ps.season = 2022
GROUP BY t.team_name
ORDER BY total_yellows DESC
LIMIT 1;


-- 11. Find players who won more than 15 aerial duels in a season
SELECT p.first_name, p.last_name, ps.season, ps.aerial_duels_won
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.aerial_duels_won > 15;


-- 12. Find total goals scored by each team in 2023
SELECT t.team_name, SUM(ps.goals) AS total_goals
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
JOIN Teams t ON p.team_id = t.team_id
WHERE ps.season = 2023
GROUP BY t.team_name;

-- 13. Find players who received red cards in 2023
SELECT p.first_name, p.last_name, ps.red_cards
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.season = 2023 AND ps.red_cards > 0;

-- 14. Find the player with the most assists in 2022
SELECT p.first_name, p.last_name, ps.assists
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.season = 2022
ORDER BY ps.assists DESC
LIMIT 1;

-- 15. Find the number of seasons each player has played
SELECT p.first_name, p.last_name, COUNT(DISTINCT ps.season) AS seasons_played
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
GROUP BY p.player_id;


-- 16. Find defenders with 1 or more goals in 2023
SELECT p.first_name, p.last_name, ps.goals
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE ps.season = 2023 AND p.position = 'Defender' AND ps.goals >= 1;

-- 17. Find midfielders with more than 5 total assists
SELECT p.first_name, p.last_name, SUM(ps.assists) AS total_assists
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE p.position = 'Midfielder'
GROUP BY p.player_id
HAVING total_assists > 5;

-- 18. Find teams that had a player score more than 10 goals in a season
SELECT DISTINCT t.team_name
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
JOIN Teams t ON p.team_id = t.team_id
WHERE ps.goals > 10;

-- 19. Find average goals per player per season before it
SELECT p.first_name, p.last_name, ps.season, AVG(ps.goals) AS avg_goals
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
GROUP BY p.player_id, ps.season;

-- 20. Find how many goals Sophia Smith scored in 2023
SELECT p.first_name, p.last_name, ps.season, ps.goals
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE p.first_name = 'Sophia' AND p.last_name = 'Smith' AND ps.season = 2023;

