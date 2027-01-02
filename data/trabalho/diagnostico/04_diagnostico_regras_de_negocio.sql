-- ==========================================
-- BRONZE | DIAGNOSTICO DE QUALIDADE
-- Copa do Mundo 2026
-- ==========================================

-- Tabela 1. match_events

-- 04. REGRAS DE NEGOCIO
-- Um evento pode ter minuto negativo?
SELECT *
FROM match_events
WHERE minute < 0;

-- Tabela 2. match_lineups

-- 04. REGRAS DE NEGOCIO
-- A quantidade de titulares por time e diferente de 11?
WITH titulares AS (
    SELECT
        match_id,
        team_id,
        COUNT(*) AS total_titulares
    FROM match_lineups
    WHERE is_starting_xi = 1
    GROUP BY match_id, team_id
)
SELECT *
FROM titulares
WHERE total_titulares <> 11;



-- Tabela 3. match_team_stats

-- 04. REGRAS DE NEGOCIO
-- Um time pode ter chutes no alvo acima do total de chutes?
SELECT
    match_id,
    team_id,
    total_shots,
    shots_on_target
FROM match_team_stats
WHERE shots_on_target > total_shots;

-- A soma da posse dos times de uma partida pode superar 100%?
SELECT
    match_id,
    SUM(possession_pct) AS soma_posse_bola
FROM match_team_stats
GROUP BY match_id
HAVING SUM(possession_pct) > 100;


-- Tabela 4. matches

-- 04. REGRAS DE NEGOCIO
-- Uma partida pode ter gols negativos ou o mesmo time como mandante e visitante?
SELECT *
FROM matches
WHERE home_score < 0
   OR away_score < 0;

SELECT *
FROM matches
WHERE home_team_id = away_team_id;


-- Tabela 5. matches_detailed

-- 04. REGRAS DE NEGOCIO
-- O placar detalhado pode divergir do placar de matches?
SELECT
    t1.match_id,
    t1.home_score AS home_score_detailed,
    t2.home_score AS home_score,
    t1.away_score AS away_score_detailed,
    t2.away_score AS away_score
FROM matches_detailed AS t1
JOIN matches AS t2
    ON t2.match_id = t1.match_id
WHERE t1.home_score <> t2.home_score
   OR t1.away_score <> t2.away_score;


-- Tabela 6. player_stats

-- 04. REGRAS DE NEGOCIO

-- Um jogador pode ter mais partidas iniciadas do que partidas disputadas? Os chutes no alvo podem superar os chutes totais?

SELECT * 
FROM player_stats
WHERE matches_started > matches_played;

SELECT * 
FROM player_stats
WHERE shots_on_target > shots;

-- Tabela 7. referees

-- 04. REGRAS DE NEGOCIO
-- A média de cartões por jogo pode ser negativa?

SELECT * 
FROM referees
WHERE avg_cards_per_game < 0;


-- Tabela 8. squads_and_players

-- 04. REGRAS DE NEGOCIO
-- Gols ou partidas pela selecao com valores negativos?
SELECT
    player_id,
    player_name,
    caps,
    goals
FROM squads_and_players
WHERE caps < 0
   OR goals < 0;

-- Data de nascimento posterior ao fim do torneio?
SELECT
    player_id,
    player_name,
    date_of_birth
FROM squads_and_players
WHERE date_of_birth > '2026-07-19';



-- Tabela 9. teams

-- 04. REGRAS DE NEGOCIO
-- Ranking pre-torneio fora do dominio positivo?
SELECT
    team_id,
    team_name,
    fifa_ranking_pre_tournament
FROM teams
WHERE fifa_ranking_pre_tournament <= 0;



-- Tabela 10. tournament_stages

-- 04. REGRAS DE NEGOCIO
-- O indicador de mata-mata e coerente com a fase?
SELECT
    stage_id,
    stage_name,
    is_knockout
FROM tournament_stages
WHERE (stage_name = 'Group Stage' AND is_knockout <> 'False')
   OR (stage_name <> 'Group Stage' AND is_knockout <> 'True');



-- Tabela 11. venues

-- 04. REGRAS DE NEGOCIO
-- Capacidade deve ser positiva e coordenadas devem estar dentro do globo?
SELECT
    venue_id,
    stadium_name,
    capacity,
    latitude,
    longitude
FROM venues
WHERE capacity <= 0
   OR latitude < -90
   OR latitude > 90
   OR longitude < -180
   OR longitude > 180;
