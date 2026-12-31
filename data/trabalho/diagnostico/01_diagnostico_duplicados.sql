-- ==========================================
-- BRONZE | DIAGNOSTICO DE QUALIDADE
-- Copa do Mundo 2026
-- ==========================================

-- Tabela 1. match_events

-- 01. DUPLICADOS


-- Verifica se o campo event_id se repete na tabela match_events. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT event_id,
        COUNT(*) AS quantidade
FROM match_events
GROUP BY event_id
HAVING COUNT(*) > 1;


-- Tabela 2. match_lineups

-- 01. DUPLICADOS


-- Verifica se o campo lineup_id se repete na tabela match_lineups. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT lineup_id,
        COUNT(*) AS quantidade
FROM match_lineups
GROUP BY lineup_id
HAVING COUNT(*) > 1;




-- Verifica se a combinacao dos campos match_id e player_id se repete na tabela match_lineups. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT match_id, player_id,
        COUNT(*) AS quantidade
FROM match_lineups
GROUP BY match_id, player_id
HAVING COUNT(*) > 1;


-- Tabela 3. match_team_stats

-- 01. DUPLICADOS


-- Verifica se a combinacao dos campos match_id e team_id se repete na tabela match_team_stats. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT match_id, team_id,
        COUNT(*) AS quantidade
FROM match_team_stats
GROUP BY match_id, team_id
HAVING COUNT(*) > 1;


-- Tabela 4. matches

-- 01. DUPLICADOS


-- Verifica se o campo match_id se repete na tabela matches. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT match_id,
        COUNT(*) AS quantidade
FROM matches
GROUP BY match_id
HAVING COUNT(*) > 1;


-- Tabela 5. matches_detailed

-- 01. DUPLICADOS


-- Verifica se o campo match_id se repete na tabela matches_detailed. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT match_id,
        COUNT(*) AS quantidade
FROM matches_detailed
GROUP BY match_id
HAVING COUNT(*) > 1;


-- Tabela 6. player_stats

-- 01. DUPLICADOS


-- Verifica se o campo player_id se repete na tabela player_stats. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT player_id,
        COUNT(*) AS quantidade
FROM player_stats
GROUP BY player_id
HAVING COUNT(*) > 1;


-- Tabela 7. referees

-- 01. DUPLICADOS


-- Verifica se o campo referee_id se repete na tabela referees. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT referee_id,
        COUNT(*) AS quantidade
FROM referees
GROUP BY referee_id
HAVING COUNT(*) > 1;




-- Verifica se a combinacao dos campos name e country se repete na tabela referees. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT name, country,
        COUNT(*) AS quantidade
FROM referees
GROUP BY name, country
HAVING COUNT(*) > 1;


-- Tabela 8. squads_and_players

-- 01. DUPLICADOS


-- Verifica se o campo player_id se repete na tabela squads_and_players. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT player_id,
        COUNT(*) AS quantidade
FROM squads_and_players
GROUP BY player_id
HAVING COUNT(*) > 1;




-- Verifica se a combinacao dos campos team_id e player_name se repete na tabela squads_and_players. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT team_id, player_name,
        COUNT(*) AS quantidade
FROM squads_and_players
GROUP BY team_id, player_name
HAVING COUNT(*) > 1;


-- Tabela 9. teams

-- 01. DUPLICADOS


-- Verifica se o campo team_id se repete na tabela teams. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT team_id,
        COUNT(*) AS quantidade
FROM teams
GROUP BY team_id
HAVING COUNT(*) > 1;




-- Verifica se o campo fifa_code se repete na tabela teams. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT fifa_code,
        COUNT(*) AS quantidade
FROM teams
GROUP BY fifa_code
HAVING COUNT(*) > 1;




-- Verifica se o campo team_name se repete na tabela teams. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT team_name,
        COUNT(*) AS quantidade
FROM teams
GROUP BY team_name
HAVING COUNT(*) > 1;


-- Tabela 10. tournament_stages

-- 01. DUPLICADOS


-- Verifica se o campo stage_id se repete na tabela tournament_stages. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT stage_id,
        COUNT(*) AS quantidade
FROM tournament_stages
GROUP BY stage_id
HAVING COUNT(*) > 1;




-- Verifica se o campo stage_name se repete na tabela tournament_stages. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT stage_name,
        COUNT(*) AS quantidade
FROM tournament_stages
GROUP BY stage_name
HAVING COUNT(*) > 1;


-- Tabela 11. venues

-- 01. DUPLICADOS


-- Verifica se o campo venue_id se repete na tabela venues. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT venue_id,
        COUNT(*) AS quantidade
FROM venues
GROUP BY venue_id
HAVING COUNT(*) > 1;




-- Verifica se a combinacao dos campos stadium_name, city e country se repete na tabela venues. COUNT(*) mostra quantas vezes cada valor ou combinacao aparece.

SELECT stadium_name, city, country,
        COUNT(*) AS quantidade
FROM venues
GROUP BY stadium_name, city, country
HAVING COUNT(*) > 1;
