create database football_league;
use football_league;

-- Table 1: Teams (Parent table)
CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL UNIQUE,
    city VARCHAR(50),
    founded_year INT CHECK (founded_year >= 1900)
);

INSERT INTO Teams VALUES
(1, 'Mumbai Strikers', 'Mumbai', 2005),
(2, 'Delhi Dynamos', 'Delhi', 2010),
(3, 'Chennai Chargers', 'Chennai', 2008),
(4, 'Bangalore Blasters', 'Bangalore', 2012),
(5, 'Kolkata Kings', 'Kolkata', 2003);


-- Table 2: Players (Child of Teams)
CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    team_id INT,
    position VARCHAR(20) NOT NULL,
    jersey_number INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);

INSERT INTO Players VALUES
(101, 'Ravi Kumar', 1, 'Forward', 9),
(102, 'Aman Gupta', 1, 'Midfielder', 8),
(103, 'Priya Sharma', 2, 'Forward', 11),
(104, 'Karan Mehta', 2, 'Defender', 4),
(105, 'Sneha Iyer', 3, 'Forward', 7),
(106, 'Rohit Verma', 3, 'Midfielder', 10),
(107, 'Divya Nair', 4, 'Defender', 3),
(108, 'Anjali Singh', 4, 'Forward', 15),
(109, 'Vikram Rao', 5, 'Midfielder', 6),
(110, 'Neha Joshi', 5, 'Forward', 19);

-- Table 3: MatchStats (Child of Players)
CREATE TABLE MatchStats (
    stat_id INT PRIMARY KEY,
    player_id INT,
    match_date DATE,
    goals_scored INT DEFAULT 0 CHECK (goals_scored >= 0),
    assists INT DEFAULT 0 CHECK (assists >= 0),
    minutes_played INT CHECK (minutes_played BETWEEN 0 AND 90),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

INSERT INTO MatchStats VALUES
(1, 101, '2026-06-01', 2, 1, 90),
(2, 101, '2026-06-08', 1, 0, 85),
(3, 102, '2026-06-01', 0, 2, 90),
(4, 102, '2026-06-08', 1, 1, 78),
(5, 103, '2026-06-02', 3, 0, 90),
(6, 103, '2026-06-09', 0, 1, 60),
(7, 104, '2026-06-02', 0, 0, 90),
(8, 105, '2026-06-03', 2, 1, 88),
(9, 105, '2026-06-10', 1, 0, 70),
(10, 106, '2026-06-03', 0, 3, 90),
(11, 107, '2026-06-04', 0, 0, 90),
(12, 108, '2026-06-04', 2, 0, 65),
(13, 108, '2026-06-11', 2, 1, 90),
(14, 109, '2026-06-05', 0, 2, 90),
(15, 110, '2026-06-05', 3, 0, 75),
(16, 110, '2026-06-12', 1, 1, 90);

select * from Teams;
select * from Players;
select * from Matchstats;

-- List every player along with their team name
select p.player_id,p.player_name,t.team_name
from Players p -- Keep Parent table name should be left side
inner join
Teams t
on p.team_id = t.team_id;

-- Find the total number of players in each Team
select t.team_name, count(p.player_id) as Total_players
from Teams t
inner join
Players p
on t.team_id = p.team_id
group by t.team_name;

-- Find teams that have more than 2 players

select t.team_name , count(p.player_id) as Total_players
from Teams t
inner join
Players p
on
t.team_id = p.team_id
group by t.team_name
having Total_players >2; -- only on Having function the alias name can used

-- Find the total goal scores by each player across all matches
select  p.player_name, sum(m.goals_scored) as Total_goals
from players p
inner join
MatchStats m
on
p.player_id = m.player_id
group by p.player_name
order by Total_goals desc;
-- limit 3; -- For Top 3 Player

-- Find the total goal scored by each team
select t.team_name, sum(m.goals_scored) as Total_goals
from Teams t
inner join Players p
on t.team_id = p.team_id
inner join Matchstats m
on p.player_id = m.player_id
group by t.team_name
order by Total_goals desc;

-- ⁠Find players who have scored more than 2 goals in total.
select p.player_name, sum(m.goals_scored) as Total_Score
from Players p
inner join
Matchstats m
on p.player_id = m.player_id
Group by p.player_name
having Total_Score > 2
order by Total_Score desc;

-- ⁠Find teams whose total goals scored is more than 4.
select t.team_name, sum(m.goals_scored) as Total_goal
from Teams t
inner join players p
on t.team_id = p.team_id
inner join matchstats m
on p.player_id = m.player_id
group by t.team_name
having Total_goal > 4
order by Total_goal desc;
--  ⁠Find the average goals scored per match for each player.
select p.player_name, round(avg(m.goals_scored),0) as Avg_Goal_Scored
from players p
inner join matchstats m
on p.player_id = m.player_id
group by p.player_name
order by Avg_Goal_Scored desc;
--  ⁠Find players whose average assists per match is  greater than 1.
select p.player_name, round(avg(m.assists),0) as Avg_Assists
from players p
inner join Matchstats m
on p.player_id = m.player_id
group by p.player_name
having Avg_Assists > 1
order by Avg_Assists desc;
--  ⁠Find the number of matches played by each player.
select p.player_name, count(m.stat_id) as Number_of_matches
from players p
inner join matchstats m
on p.player_id = m.player_id
group by p.player_name
order by Number_of_matches desc;
--  ⁠Find the total minutes played by each team.
select t.team_name, sum(m.minutes_played)  as Total_Minutes
from Teams t
inner join players p
on t.team_id = p.team_id
inner join matchstats m
on p.player_id = m.player_id
group by t.team_name
order by Total_Minutes desc;
--  ⁠Find the total goals scored by players in each position (Forward, Midfielder, Defender).
select p.position, sum(m.goals_scored) as Total_goals
from players p
inner join 
matchstats m
on p.player_id = m.player_id
group by p.position 
order by Total_goals desc;
--  ⁠Find positions where the average goals scored per match is more than 1
select p.position, round(avg(m.goals_scored),2) as Avg_Goals
from players p
inner join
matchstats m
on p.player_id = m.player_id
group by p.position
having Avg_Goals >1
order by Avg_goals desc;
--  ⁠Find players who have not scored a single goal in any match.
select p.player_name, sum(m.goals_scored) as Total_Scored
from Players p
inner join
matchstats m
on p.player_id = m.player_id
group by p.player_name
having Total_Scored = 0;
--  ⁠Find the team with the highest total goals scored.
select t.team_name, max(m.goals_scored) as Highest_Total_Goals
from Teams t
inner join
Players p
on t.team_id = p.team_id
inner join
Matchstats m
on p.player_id = m.player_id
group by t.team_name
order by Highest_Total_Goals desc;

-- ⁠Find positions where the average goals scored per match is more than 1.
select p.position, avg(m.goals_scored) as Avg_Goals
from players p
inner join
matchstats m
on p.player_id = m.player_id
group by p.position
having Avg_Goals >1
order by Avg_Goals desc;

-- ⁠Find the total assists given by each team.
select t.team_name, sum(m.assists) as Total_Assists
from teams t
inner join
players p
on p.team_id = t.team_id
inner join
matchstats m
on p.player_id = m.player_id
group by t.team_name
order by Total_Assists desc;
-- Find teams whose total assists are less than 3.
select t.team_name, sum(m.assists) as Total_Assists
from teams t
inner join
players p
on p.team_id = t.team_id
inner join
matchstats m
on p.player_id = m.player_id
group by t.team_name
having Total_Assists < 3
order by Total_Assists desc;
-- Find the number of players per position across the whole league.
Select position, count(player_name) as Number_of_player
from Players
group by position;
-- Find the average minutes played by players in each team.
select t.team_name, round(avg(m.minutes_played),2)  as Avg_Minutes
from Teams t
inner join players p
on t.team_id = p.team_id
inner join matchstats m
on p.player_id = m.player_id
group by t.team_name
order by Avg_Minutes desc;
-- Find teams where the average minutes played is more than 80.
select t.team_name, round(avg(m.minutes_played),2)  as Avg_Minutes
from Teams t
inner join players p
on t.team_id = p.team_id
inner join matchstats m
on p.player_id = m.player_id
group by t.team_name
having Avg_Minutes >80
order by Avg_Minutes desc;
-- Find the highest single-match goal count recorded by each player.
select p.player_name ,max(m.goals_scored) as Highest_Goal
from Players p
inner join
Matchstats m
on p.player_id = m.Player_id
group by p.Player_name
order by Highest_Goal desc;
-- Find players whose best single-match goal count is 3 or more.
select p.player_name ,max(m.goals_scored) as Highest_Goal
from Players p
inner join
Matchstats m
on p.player_id = m.Player_id
group by p.Player_name
having Highest_Goal > 3
order by Highest_Goal desc;
-- ⁠Find the total number of matches recorded for each team.
select t.team_name, count(m.stat_id) as Total_no_of_matches
from Teams t
inner join
players p
on t.team_id = p.team_id
inner join
MatchStats m
on p.player_id = m.player_id
group by t.team_name
Order by Total_no_of_matches desc;

-- Find the combined goals + assists (total contributions) for each player.
select p.player_name, sum(m.goals_scored + m.assists) as Total_contributions
from players p
inner join 
matchstats m
on p.player_id = m.player_id
Group by p.player_name
order by Total_contributions desc;
-- Find players whose combined goals + assists is greater than 4.
select p.player_name, sum(m.goals_scored + m.assists) as Total_contributions
from players p
inner join 
matchstats m
on p.player_id = m.player_id
Group by p.player_name
having Total_contributions >4
order by Total_contributions desc;
-- Find the minimum minutes played in a single match for each player.
select p.player_name, min(m.minutes_played) as Minimum_minutes_played
from Players p
inner join
matchstats m
on p.player_id = m.player_id
group by p.player_name
order by Minimum_minutes_played desc;
-- Find the number of goals scored by each team, only counting teams founded after 2005.
select t.team_name, count(m.goals_scored) as No_of_goals
from teams t
inner join
players p
on t.team_id = p.team_id
inner join
matchstats m
on p.player_id = m.player_id
group by t.team_name
order by No_of_goals desc;
-- ⁠Find positions where more than 3 matches have been recorded in total.
select p.position, count(m.stat_id) as Total_Matches
from Players p
inner join 
Matchstats m
on p.player_id = m.player_id
group by p.position
having Total_Matches >3;
-- Find teams whose players have collectively played more than 300 total minutes.
select t.team_name,sum(m.minutes_played)as Total_minutes_played
from Teams t
inner join
Players p
on t.team_id = p.team_id
inner join
matchstats m
on p.player_id = m.player_id
group by t.team_name
having Total_minutes_played >300
order by Total_minutes_played desc;
-- Find each team's average goals scored per player (total team goals divided by number of distinct players who scored), showing only teams averaging more than 1 goal per player.
select t.team_name,
round(sum(m.goals_scored)/count(distinct p.player_id),0) as 
avg_goals_per_player
from Teams t
inner join Players p 
on t.team_id = p.team_id
inner join MatchStats m
on p.player_id= m.player_id
group by t.team_name
having avg_goals_per_player>1;