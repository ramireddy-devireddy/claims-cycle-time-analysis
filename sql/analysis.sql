-- Claims operations analysis (SQLite-compatible, runs against synthetic_claims.csv loaded as `claims`)

-- 1. KPI summary: volume, long-cycle share, reopen rate
SELECT COUNT(*) AS claims,
       ROUND(100.0 * AVG(cycle_days > 30), 1) AS pct_over_30_days,
       ROUND(100.0 * AVG(reopened), 1) AS reopen_pct
FROM claims;

-- 2. Does document completeness at intake predict cycle time?
SELECT documents_complete,
       COUNT(*) AS claims,
       ROUND(AVG(cycle_days), 1) AS avg_cycle_days,
       ROUND(100.0 * AVG(cycle_days > 30), 1) AS pct_over_30_days
FROM claims
GROUP BY documents_complete;

-- 3. Where do long cycles concentrate?
SELECT complexity,
       COUNT(*) AS claims,
       ROUND(AVG(cycle_days), 1) AS avg_cycle_days,
       ROUND(100.0 * AVG(reopened), 1) AS reopen_pct
FROM claims
GROUP BY complexity;

-- 4. Channel comparison, controlling for nothing (descriptive only)
SELECT channel,
       COUNT(*) AS claims,
       ROUND(100.0 * AVG(documents_complete), 1) AS pct_complete_docs,
       ROUND(AVG(cycle_days), 1) AS avg_cycle_days
FROM claims
GROUP BY channel;
