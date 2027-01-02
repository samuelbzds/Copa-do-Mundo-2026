-- ==========================================
-- BRONZE | DIAGNOSTICO DE QUALIDADE
-- Copa do Mundo 2026
-- ==========================================
-- Verifica tipos declarados e formatos; valores NULL ficam no diagnostico 02.

-- Tabela 1: match_events
PRAGMA table_info('match_events');

-- Tabela 2: match_lineups
PRAGMA table_info('match_lineups');

-- Tabela 3: match_team_stats
PRAGMA table_info('match_team_stats');

SELECT
    match_id,
    team_id,
    last_updated
FROM match_team_stats
WHERE typeof(last_updated) NOT IN ('null', 'text')
   OR length(last_updated) <> 10
   OR (date(last_updated, '+0 days') IS NULL AND last_updated IS NOT NULL)
   OR date(last_updated, '+0 days') <> last_updated;

-- Tabela 4: matches
PRAGMA table_info('matches');

SELECT
    match_id,
    date
FROM matches
WHERE typeof(date) NOT IN ('null', 'text')
   OR length(date) <> 10
   OR (date(date, '+0 days') IS NULL AND date IS NOT NULL)
   OR date(date, '+0 days') <> date;

SELECT
    match_id,
    kickoff_time_utc
FROM matches
WHERE typeof(kickoff_time_utc) NOT IN ('null', 'text')
   OR NOT (
       kickoff_time_utc GLOB '[01][0-9]:[0-5][0-9]'
       OR kickoff_time_utc GLOB '2[0-3]:[0-5][0-9]'
   );

-- Tabela 5: matches_detailed
PRAGMA table_info('matches_detailed');

SELECT
    match_id,
    date
FROM matches_detailed
WHERE typeof(date) NOT IN ('null', 'text')
   OR length(date) <> 10
   OR (date(date, '+0 days') IS NULL AND date IS NOT NULL)
   OR date(date, '+0 days') <> date;

SELECT
    match_id,
    kickoff_time_utc
FROM matches_detailed
WHERE typeof(kickoff_time_utc) NOT IN ('null', 'text')
   OR NOT (
       kickoff_time_utc GLOB '[01][0-9]:[0-5][0-9]'
       OR kickoff_time_utc GLOB '2[0-3]:[0-5][0-9]'
   );

-- Tabela 6: player_stats
PRAGMA table_info('player_stats');

SELECT
    player_id,
    last_verified
FROM player_stats
WHERE typeof(last_verified) NOT IN ('null', 'text')
   OR length(last_verified) <> 10
   OR (date(last_verified, '+0 days') IS NULL AND last_verified IS NOT NULL)
   OR date(last_verified, '+0 days') <> last_verified;

-- Tabela 7: referees
PRAGMA table_info('referees');

-- Tabela 8: squads_and_players
PRAGMA table_info('squads_and_players');

SELECT
    player_id,
    date_of_birth
FROM squads_and_players
WHERE typeof(date_of_birth) NOT IN ('null', 'text')
   OR length(date_of_birth) <> 10
   OR (date(date_of_birth, '+0 days') IS NULL AND date_of_birth IS NOT NULL)
   OR date(date_of_birth, '+0 days') <> date_of_birth;

-- Tabela 9: teams
PRAGMA table_info('teams');

SELECT
    team_id,
    fifa_code
FROM teams
WHERE typeof(fifa_code) NOT IN ('null', 'text')
   OR fifa_code NOT GLOB '[A-Z][A-Z][A-Z]';

-- Tabela 10: tournament_stages
PRAGMA table_info('tournament_stages');

-- Tipo real diferente do INTEGER declarado no esquema.
SELECT stage_id, is_knockout, typeof(is_knockout) AS tipo_real
FROM tournament_stages
WHERE is_knockout IS NOT NULL
  AND typeof(is_knockout) <> 'integer';

-- Tabela 11: venues
PRAGMA table_info('venues');
