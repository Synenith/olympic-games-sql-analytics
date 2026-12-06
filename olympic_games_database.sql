CREATE TABLE countries (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50) NOT NULL,
    continent VARCHAR(30) NOT NULL
);

CREATE TABLE athletes (
    athlete_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    birth_year INT NOT NULL,
    country_id INT,
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

CREATE TABLE results (
    result_id INT PRIMARY KEY,
    athlete_id INT,
    sport_name VARCHAR(50) NOT NULL,
    medal_type VARCHAR(15) NOT NULL,
    olympic_year INT NOT NULL,
    score_value DECIMAL(6,2) NOT NULL,
    FOREIGN KEY (athlete_id) REFERENCES athletes(athlete_id)
);

-- Olkeler cedveline melumatlarin elave edilmesi
INSERT INTO countries (country_id, country_name, continent) VALUES
(1, 'Azerbaijan', 'Europe'),
(2, 'USA', 'North America'),
(3, 'Japan', 'Asia'),
(4, 'Germany', 'Europe'),
(5, 'Brazil', 'South America'),
(6, 'Australia', 'Oceania'),
(7, 'Turkey', 'Asia'),
(8, 'France', 'Europe');

-- Idmancilar cedveline melumatlarin elave edilmesi
INSERT INTO athletes (athlete_id, full_name, gender, birth_year, country_id) VALUES
(101, 'Hidayat Heydarov', 'Male', 1997, 1),
(102, 'Zelym Kotsoiev', 'Male', 1998, 1),
(103, 'Mariya Stadnik', 'Female', 1988, 1),
(104, 'Simone Biles', 'Female', 1997, 2),
(105, 'Caeleb Dressel', 'Male', 1996, 2),
(106, 'Noah Lyles', 'Male', 1997, 2),
(107, 'Yuto Horigome', 'Male', 1999, 3),
(108, 'Uta Abe', 'Female', 2000, 3),
(109, 'Lukas Maertens', 'Male', 2001, 4),
(110, 'Darja Varfolomeev', 'Female', 2006, 4),
(111, 'Rebeca Andrade', 'Female', 1999, 5),
(112, 'Beatriz Souza', 'Female', 1998, 5),
(113, 'Ariarne Titmus', 'Female', 2000, 6),
(114, 'Kaylee McKeown', 'Female', 2001, 6),
(115, 'Mete Gazoz', 'Male', 1999, 7),
(116, 'Busenaz Surmeneli', 'Female', 1998, 7),
(117, 'Leon Marchand', 'Male', 2002, 8),
(118, 'Teddy Riner', 'Male', 1989, 8);

-- Neticeler ve medallar cedveline melumatlarin elave edilmesi
INSERT INTO results (result_id, athlete_id, sport_name, medal_type, olympic_year, score_value) VALUES
(1, 101, 'Judo', 'Gold', 2024, 98.50),
(2, 102, 'Judo', 'Gold', 2024, 97.20),
(3, 103, 'Wrestling', 'Silver', 2020, 89.00),
(4, 103, 'Wrestling', 'Bronze', 2016, 85.40),
(5, 104, 'Gymnastics', 'Gold', 2024, 99.10),
(6, 104, 'Gymnastics', 'Silver', 2024, 94.80),
(7, 104, 'Gymnastics', 'Bronze', 2020, 91.50),
(8, 105, 'Swimming', 'Gold', 2020, 96.40),
(9, 105, 'Swimming', 'Gold', 2024, 95.90),
(10, 106, 'Athletics', 'Gold', 2024, 98.80),
(11, 106, 'Athletics', 'Bronze', 2020, 92.10),
(12, 107, 'Skateboarding', 'Gold', 2024, 93.45),
(13, 107, 'Skateboarding', 'Gold', 2020, 92.80),
(14, 108, 'Judo', 'Gold', 2020, 96.00),
(15, 108, 'Judo', 'Silver', 2024, 93.10),
(16, 109, 'Swimming', 'Gold', 2024, 95.20),
(17, 110, 'Gymnastics', 'Gold', 2024, 97.60),
(18, 111, 'Gymnastics', 'Gold', 2024, 96.80),
(19, 111, 'Gymnastics', 'Silver', 2024, 95.10),
(20, 111, 'Gymnastics', 'Gold', 2020, 94.90),
(21, 112, 'Judo', 'Gold', 2024, 95.70),
(22, 113, 'Swimming', 'Gold', 2024, 98.20),
(23, 113, 'Swimming', 'Gold', 2020, 97.50),
(24, 114, 'Swimming', 'Gold', 2024, 97.90),
(25, 114, 'Swimming', 'Bronze', 2024, 91.80),
(26, 115, 'Archery', 'Gold', 2020, 94.30),
(27, 115, 'Archery', 'Bronze', 2024, 90.60),
(28, 116, 'Boxing', 'Gold', 2020, 95.00),
(29, 117, 'Swimming', 'Gold', 2024, 99.40),
(30, 117, 'Swimming', 'Gold', 2024, 98.90),
(31, 118, 'Judo', 'Gold', 2024, 97.80),
(32, 118, 'Judo', 'Bronze', 2020, 91.20),
(33, 101, 'Judo', 'Bronze', 2020, 88.70),
(34, 105, 'Swimming', 'Silver', 2024, 94.00);

-- 1. Umumi medal ve netice sayi
SELECT COUNT(*) AS total_medals
FROM results;

-- 2. Medal novleri uzre statistika
SELECT medal_type, COUNT(*) AS medal_count
FROM results
GROUP BY medal_type
ORDER BY medal_count DESC;

-- 3. En cox medal qazanilan idman novleri
SELECT sport_name, COUNT(*) AS total_wins
FROM results
GROUP BY sport_name
ORDER BY total_wins DESC;

-- 4. Idman novleri uzre orta xal gostericisi
SELECT sport_name, ROUND(AVG(score_value), 2) AS average_score
FROM results
GROUP BY sport_name
ORDER BY average_score DESC;

-- 5. En yuksek ve en asagi xal neticeleri
SELECT MAX(score_value) AS highest_score, MIN(score_value) AS lowest_score
FROM results;

-- 6. Olimpiya illeri uzre qazanilan medallarin tehlili
SELECT olympic_year, COUNT(*) AS medals_by_year, ROUND(AVG(score_value), 2) AS avg_yearly_score
FROM results
WHERE olympic_year BETWEEN 2016 AND 2024
GROUP BY olympic_year
ORDER BY olympic_year ASC;

-- 7. Olkeler ve qiteler uzre medal muqayisesi (JOIN istifadesi)
SELECT c.country_name, c.continent, COUNT(r.result_id) AS total_medals
FROM countries c
JOIN athletes a ON c.country_id = a.country_id
JOIN results r ON a.athlete_id = r.athlete_id
WHERE r.medal_type IN ('Gold', 'Silver', 'Bronze')
GROUP BY c.country_name, c.continent
ORDER BY total_medals DESC;

-- 8. Cinsiyyet uzre orta xal ve medal sayi muqayisesi
SELECT a.gender, COUNT(r.result_id) AS medal_count, ROUND(AVG(r.score_value), 2) AS avg_score
FROM athletes a
JOIN results r ON a.athlete_id = r.athlete_id
GROUP BY a.gender;

-- 9. Umumi orta xaldan yuksek netice gosteren idmancilar (Subquery)
SELECT DISTINCT a.full_name, r.sport_name, r.score_value
FROM athletes a
JOIN results r ON a.athlete_id = r.athlete_id
WHERE r.score_value > (
    SELECT AVG(score_value)
    FROM results
)
ORDER BY r.score_value DESC;

-- 10. Adi 'A' ve ya 'S' herfi ile baslayan idmancilarin qizil medallari
SELECT a.full_name, c.country_name, r.sport_name, r.olympic_year
FROM athletes a
JOIN countries c ON a.country_id = c.country_id
JOIN results r ON a.athlete_id = r.athlete_id
WHERE (a.full_name LIKE 'A%' OR a.full_name LIKE 'S%')
  AND r.medal_type = 'Gold';
