-- ==========================================
-- BRONZE | DIAGNOSTICO DE QUALIDADE
-- Copa do Mundo 2026
-- ==========================================

-- Tabela 1. match_lineups

-- 05. VALORES EXTREMOS E OUTLIERS

-- IQR dos minutos totais por jogador; valores extremos podem refletir mais partidas.
WITH t1 AS (
    SELECT
        player_id,
        COUNT(DISTINCT match_id) AS partidas,
        SUM(minutes_played) AS total_minutos
    FROM match_lineups
    GROUP BY player_id
), t2 AS (
    SELECT
        player_id,
        partidas,
        total_minutos,
        ROW_NUMBER() OVER (ORDER BY total_minutos) AS posicao,
        COUNT(*) OVER () AS total_jogadores
    FROM t1
), t3 AS (
    SELECT
        MAX(CASE
            WHEN posicao = (total_jogadores + 3) / 4 THEN total_minutos
        END) AS q1,
        MAX(CASE
            WHEN posicao = (3 * total_jogadores + 3) / 4 THEN total_minutos
        END) AS q3
    FROM t2
), t4 AS (
    SELECT
        q1,
        q3,
        q1 - 1.5 * (q3 - q1) AS limite_inferior,
        q3 + 1.5 * (q3 - q1) AS limite_superior
    FROM t3
)
SELECT
    t2.player_id,
    t5.player_name,
    t2.partidas,
    t2.total_minutos,
    ROUND(t4.q1, 2) AS q1,
    ROUND(t4.q3, 2) AS q3,
    ROUND(t4.limite_inferior, 2) AS limite_inferior,
    ROUND(t4.limite_superior, 2) AS limite_superior
FROM t2
CROSS JOIN t4
LEFT JOIN player_stats AS t5
    ON t5.player_id = t2.player_id
WHERE t2.total_minutos < t4.limite_inferior
   OR t2.total_minutos > t4.limite_superior
ORDER BY t2.total_minutos DESC;

-- Tabela 2. match_team_stats

-- 05. VALORES EXTREMOS E OUTLIERS

-- IQR por medida, comparando os registros de cada time nas partidas.
-- Cartoes considera amarelos, segundos amarelos e vermelhos.
WITH t1 AS (
    SELECT match_id, team_id, 'total_shots' AS metrica, total_shots AS valor
    FROM match_team_stats
    UNION ALL
    SELECT match_id, team_id, 'possession_pct' AS metrica, possession_pct AS valor
    FROM match_team_stats
    UNION ALL
    SELECT match_id, team_id, 'fouls' AS metrica, fouls AS valor
    FROM match_team_stats
    UNION ALL
    SELECT
        match_id,
        team_id,
        'total_cards' AS metrica,
        yellow_cards + second_yellow_cards + red_cards AS valor
    FROM match_team_stats
), t2 AS (
    SELECT
        match_id,
        team_id,
        metrica,
        valor,
        ROW_NUMBER() OVER (PARTITION BY metrica ORDER BY valor) AS posicao,
        COUNT(*) OVER (PARTITION BY metrica) AS total_valores
    FROM t1
    WHERE valor IS NOT NULL
), t3 AS (
    SELECT
        metrica,
        MAX(CASE
            WHEN posicao = (total_valores + 3) / 4 THEN valor
        END) AS q1,
        MAX(CASE
            WHEN posicao = (3 * total_valores + 3) / 4 THEN valor
        END) AS q3
    FROM t2
    GROUP BY metrica
), t4 AS (
    SELECT
        metrica,
        q1,
        q3,
        q1 - 1.5 * (q3 - q1) AS limite_inferior,
        q3 + 1.5 * (q3 - q1) AS limite_superior
    FROM t3
)
SELECT
    t2.match_id,
    t2.team_id,
    t2.metrica,
    t2.valor,
    ROUND(t4.q1, 2) AS q1,
    ROUND(t4.q3, 2) AS q3,
    ROUND(t4.limite_inferior, 2) AS limite_inferior,
    ROUND(t4.limite_superior, 2) AS limite_superior
FROM t2
JOIN t4
    ON t4.metrica = t2.metrica
WHERE t2.valor < t4.limite_inferior
   OR t2.valor > t4.limite_superior
ORDER BY t2.metrica, t2.valor DESC;

-- Tabela 3. matches

-- 05. VALORES EXTREMOS E OUTLIERS

-- IQR da diferenca absoluta entre gols marcados e xG por equipe.
WITH t1 AS (
    SELECT
        match_id,
        home_team_id AS team_id,
        ABS(home_score - home_xg) AS diferenca_gols_xg
    FROM matches
    WHERE home_score IS NOT NULL
      AND home_xg IS NOT NULL
    UNION ALL
    SELECT
        match_id,
        away_team_id AS team_id,
        ABS(away_score - away_xg) AS diferenca_gols_xg
    FROM matches
    WHERE away_score IS NOT NULL
      AND away_xg IS NOT NULL
), t2 AS (
    SELECT
        match_id,
        team_id,
        diferenca_gols_xg,
        ROW_NUMBER() OVER (ORDER BY diferenca_gols_xg) AS posicao,
        COUNT(*) OVER () AS total_valores
    FROM t1
), t3 AS (
    SELECT
        MAX(CASE WHEN posicao = (total_valores + 3) / 4 THEN diferenca_gols_xg END) AS q1,
        MAX(CASE WHEN posicao = (3 * total_valores + 3) / 4 THEN diferenca_gols_xg END) AS q3
    FROM t2
), t4 AS (
    SELECT
        q1,
        q3,
        q1 - 1.5 * (q3 - q1) AS limite_inferior,
        q3 + 1.5 * (q3 - q1) AS limite_superior
    FROM t3
)
SELECT
    t2.match_id,
    t2.team_id,
    ROUND(t2.diferenca_gols_xg, 2) AS diferenca_gols_xg,
    ROUND(t4.q1, 2) AS q1,
    ROUND(t4.q3, 2) AS q3,
    ROUND(t4.limite_inferior, 2) AS limite_inferior,
    ROUND(t4.limite_superior, 2) AS limite_superior
FROM t2
CROSS JOIN t4
WHERE t2.diferenca_gols_xg < t4.limite_inferior
   OR t2.diferenca_gols_xg > t4.limite_superior
ORDER BY t2.diferenca_gols_xg DESC;

-- Tabela 4. squads_and_players

-- 05. VALORES EXTREMOS E OUTLIERS

-- IQR do valor de mercado, comparando jogadores da mesma posicao.
WITH t1 AS (
    SELECT
        player_id,
        player_name,
        position,
        market_value_eur
    FROM squads_and_players
    WHERE market_value_eur IS NOT NULL
      AND position IS NOT NULL
), t2 AS (
    SELECT
        player_id,
        player_name,
        position,
        market_value_eur,
        ROW_NUMBER() OVER (PARTITION BY position ORDER BY market_value_eur) AS posicao,
        COUNT(*) OVER (PARTITION BY position) AS total_valores
    FROM t1
), t3 AS (
    SELECT
        position,
        MAX(CASE WHEN posicao = (total_valores + 3) / 4 THEN market_value_eur END) AS q1,
        MAX(CASE WHEN posicao = (3 * total_valores + 3) / 4 THEN market_value_eur END) AS q3
    FROM t2
    GROUP BY position
), t4 AS (
    SELECT
        position,
        q1,
        q3,
        q1 - 1.5 * (q3 - q1) AS limite_inferior,
        q3 + 1.5 * (q3 - q1) AS limite_superior
    FROM t3
)
SELECT
    t2.player_id,
    t2.player_name,
    t2.position,
    t2.market_value_eur,
    ROUND(t4.q1, 2) AS q1,
    ROUND(t4.q3, 2) AS q3,
    ROUND(t4.limite_inferior, 2) AS limite_inferior,
    ROUND(t4.limite_superior, 2) AS limite_superior
FROM t2
JOIN t4
    ON t4.position = t2.position
WHERE t2.market_value_eur < t4.limite_inferior
   OR t2.market_value_eur > t4.limite_superior
ORDER BY t2.position, t2.market_value_eur DESC;
