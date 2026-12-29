-- Partie 3 : la météo
-- je relie chaque vol à la météo de son aéroport au même jour et à la même heure

PRAGMA table_info(weather);

-- pluie : 39,2 % de vols en retard, contre 20,3 % quand il fait sec
SELECT CASE WHEN w.precip > 0 THEN 'pluie' ELSE 'sec' END AS meteo,
       ROUND(SUM(f.dep_delay > 15) * 100.0 / COUNT(f.dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights f
JOIN weather w
  ON f.origin = w.origin AND f.year = w.year AND f.month = w.month
 AND f.day = w.day AND f.hour = w.hour
GROUP BY meteo;

-- visibilité (moins de 5 miles = mauvaise) : 33,1 % contre 20,9 %
SELECT CASE WHEN w.visib < 5 THEN 'mauvaise' ELSE 'bonne' END AS visibilite,
       ROUND(SUM(f.dep_delay > 15) * 100.0 / COUNT(f.dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights f
JOIN weather w
  ON f.origin = w.origin AND f.year = w.year AND f.month = w.month
 AND f.day = w.day AND f.hour = w.hour
GROUP BY visibilite;

-- vent (20 ou plus = fort) : 26,7 % contre 21,2 %
SELECT CASE WHEN w.wind_speed >= 20 THEN 'fort' ELSE 'normal' END AS vent,
       ROUND(SUM(f.dep_delay > 15) * 100.0 / COUNT(f.dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights f
JOIN weather w
  ON f.origin = w.origin AND f.year = w.year AND f.month = w.month
 AND f.day = w.day AND f.hour = w.hour
GROUP BY vent;
