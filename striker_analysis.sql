-- 1. Utworzenie tabeli i wstawienie percentyli (FotMob / Opta)
DROP TABLE IF EXISTS striker_percentiles;

CREATE TABLE striker_percentiles (
    player_name VARCHAR(50),
    club VARCHAR(50),
    league VARCHAR(50),
    gls_90 NUMERIC,
    top_scorer NUMERIC,
    shots_ot NUMERIC,
    xg_90 NUMERIC,
    assists NUMERIC,
    ga_90 NUMERIC,
    acc_passes NUMERIC,
    long_passes NUMERIC,
    dribbling NUMERIC,
    recoveries NUMERIC,
    interceptions NUMERIC,
    clearances NUMERIC,
    aerial_duels NUMERIC,
    fouls NUMERIC,
    yellow_cards NUMERIC,
    minutes NUMERIC
);

INSERT INTO striker_percentiles VALUES
('Patryk Makuch', 'Rakow Czestochowa', 'Ekstraklasa', 76, 85, 85, 83, 33, 87, 18, 24, NULL, 75, 56.2, 50, 54.5, 9, 69, 85),
('Victor Lind', 'Hammarby IF', 'Allsvenskan', 89, 94, 94, 92, 98, 95, 79, 46, 69, 67, 83, 86, 88, 29, 42, 95);

-- 2. Obliczenie srednich grupowych i odwrocenie skali dyscypliny (100 - percentyl)
SELECT 
    player_name,
    club,
    ROUND((gls_90 + top_scorer + shots_ot + xg_90) / 4.0, 1) AS avg_attack,
    ROUND((assists + ga_90 + acc_passes + long_passes) / 4.0, 1) AS avg_creation_no_dribbling,
    ROUND((recoveries + interceptions + clearances + aerial_duels) / 4.0, 1) AS avg_defense,
    ROUND(((100 - fouls) + (100 - yellow_cards) + minutes) / 3.0, 1) AS avg_discipline
FROM striker_percentiles;

