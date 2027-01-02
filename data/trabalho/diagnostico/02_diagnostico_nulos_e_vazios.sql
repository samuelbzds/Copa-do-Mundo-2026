-- ==========================================
-- BRONZE | DIAGNOSTICO DE QUALIDADE
-- Copa do Mundo 2026
-- ==========================================
-- NULL e verificado nas colunas obrigatorias e chaves primarias.
-- Texto vazio ou composto apenas por espacos e verificado nas colunas textuais.
-- NULL em colunas opcionais nao e considerado erro neste diagnostico.

-- Tabela 1. match_events

-- 02. NULOS E VAZIOS


SELECT *
FROM match_events
WHERE event_id IS NULL
    OR match_id IS NULL
    OR minute IS NULL
    OR event_type IS NULL
    OR TRIM(event_type) = '';

-- Tabela 2. match_lineups

-- 02. NULOS E VAZIOS


SELECT *
FROM match_lineups
WHERE lineup_id IS NULL
    OR match_id IS NULL
    OR player_id IS NULL
    OR team_id IS NULL
    OR is_starting_xi IS NULL
    OR tactical_position IS NULL
    OR minutes_played IS NULL
    OR TRIM(tactical_position) = '';

-- Tabela 3. match_team_stats

-- 02. NULOS E VAZIOS


SELECT *
FROM match_team_stats
WHERE match_id IS NULL
    OR team_id IS NULL
    OR goals IS NULL
    OR own_goals IS NULL
    OR goals_for IS NULL
    OR goals_against IS NULL
    OR assists IS NULL
    OR yellow_cards IS NULL
    OR second_yellow_cards IS NULL
    OR red_cards IS NULL
    OR minutes_played IS NULL
    OR TRIM(player_of_the_match) = ''
    OR TRIM(data_source) = ''
    OR TRIM(last_updated) = '';

-- Tabela 4. matches

-- 02. NULOS E VAZIOS


SELECT *
FROM matches
WHERE match_id IS NULL
    OR date IS NULL
    OR kickoff_time_utc IS NULL
    OR stage_id IS NULL
    OR venue_id IS NULL
    OR home_team_id IS NULL
    OR away_team_id IS NULL
    OR status IS NULL
    OR referee_id IS NULL
    OR TRIM(date) = ''
    OR TRIM(kickoff_time_utc) = ''
    OR TRIM(status) = ''
    OR TRIM(result_type) = '';

-- Tabela 5. matches_detailed

-- 02. NULOS E VAZIOS


SELECT *
FROM matches_detailed
WHERE match_id IS NULL
    OR date IS NULL
    OR kickoff_time_utc IS NULL
    OR stage_name IS NULL
    OR stadium_name IS NULL
    OR city IS NULL
    OR country IS NULL
    OR home_team_name IS NULL
    OR home_fifa_code IS NULL
    OR away_team_name IS NULL
    OR away_fifa_code IS NULL
    OR status IS NULL
    OR TRIM(date) = ''
    OR TRIM(kickoff_time_utc) = ''
    OR TRIM(stage_name) = ''
    OR TRIM(stadium_name) = ''
    OR TRIM(city) = ''
    OR TRIM(country) = ''
    OR TRIM(home_team_name) = ''
    OR TRIM(home_fifa_code) = ''
    OR TRIM(away_team_name) = ''
    OR TRIM(away_fifa_code) = ''
    OR TRIM(status) = ''
    OR TRIM(result_type) = ''
    OR TRIM(home_goalkeeper) = ''
    OR TRIM(away_goalkeeper) = ''
    OR TRIM(player_of_the_match_name) = ''
    OR TRIM(referee_name) = '';

-- Tabela 6. player_stats

-- 02. NULOS E VAZIOS


SELECT *
FROM player_stats
WHERE player_id IS NULL
    OR player_name IS NULL
    OR team_id IS NULL
    OR position IS NULL
    OR matches_played IS NULL
    OR matches_started IS NULL
    OR minutes_played IS NULL
    OR goals IS NULL
    OR assists IS NULL
    OR yellow_cards IS NULL
    OR second_yellow_cards IS NULL
    OR red_cards IS NULL
    OR penalty_goals IS NULL
    OR own_goals IS NULL
    OR TRIM(player_name) = ''
    OR TRIM(position) = ''
    OR TRIM(data_source) = ''
    OR TRIM(last_verified) = '';

-- Tabela 7. referees

-- 02. NULOS E VAZIOS


SELECT *
FROM referees
WHERE referee_id IS NULL
    OR name IS NULL
    OR country IS NULL
    OR TRIM(name) = ''
    OR TRIM(country) = '';

-- Tabela 8. squads_and_players

-- 02. NULOS E VAZIOS


SELECT *
FROM squads_and_players
WHERE player_id IS NULL
    OR team_id IS NULL
    OR player_name IS NULL
    OR position IS NULL
    OR TRIM(player_name) = ''
    OR TRIM(position) = ''
    OR TRIM(club_team) = ''
    OR TRIM(date_of_birth) = '';

-- Tabela 9. teams

-- 02. NULOS E VAZIOS


SELECT *
FROM teams
WHERE team_id IS NULL
    OR team_name IS NULL
    OR fifa_code IS NULL
    OR group_letter IS NULL
    OR confederation IS NULL
    OR TRIM(team_name) = ''
    OR TRIM(fifa_code) = ''
    OR TRIM(group_letter) = ''
    OR TRIM(confederation) = ''
    OR TRIM(manager_name) = '';

-- Tabela 10. tournament_stages

-- 02. NULOS E VAZIOS


SELECT *
FROM tournament_stages
WHERE stage_id IS NULL
    OR stage_name IS NULL
    OR TRIM(stage_name) = '';

-- Tabela 11. venues

-- 02. NULOS E VAZIOS


SELECT *
FROM venues
WHERE venue_id IS NULL
    OR stadium_name IS NULL
    OR city IS NULL
    OR country IS NULL
    OR TRIM(stadium_name) = ''
    OR TRIM(city) = ''
    OR TRIM(country) = '';
