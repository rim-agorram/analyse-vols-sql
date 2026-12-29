-- Partie 2 : les retards
-- un vol est en retard s'il a plus de 15 min de retard

-- retard moyen par compagnie
-- Frontier est la pire (21,9 min) mais elle a seulement 685 vols
SELECT a.name, ROUND(AVG(f.arr_delay), 1) AS retard_moyen, COUNT(*) AS nb_vols
FROM flights f
JOIN airlines a ON f.carrier = a.carrier
GROUP BY a.name
ORDER BY retard_moyen DESC;

-- seulement les compagnies avec plus de 10 000 vols
-- ExpressJet : 15,8 min / American Airlines : 0,4 min
SELECT a.name, ROUND(AVG(f.arr_delay), 1) AS retard_moyen, COUNT(*) AS nb_vols
FROM flights f
JOIN airlines a ON f.carrier = a.carrier
GROUP BY a.name
HAVING COUNT(*) > 10000
ORDER BY retard_moyen DESC;

-- % de vols en retard par compagnie
-- ExpressJet 31,4 %, US Airways la meilleure avec 17,9 %
SELECT a.name,
       ROUND(SUM(f.arr_delay > 15) * 100.0 / COUNT(f.arr_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights f
JOIN airlines a ON f.carrier = a.carrier
GROUP BY a.name
HAVING COUNT(*) > 10000
ORDER BY pct_retard DESC;

-- par aéroport : EWR 24,6 %, JFK 20,7 %, LGA 18,9 %
SELECT origin,
       ROUND(SUM(dep_delay > 15) * 100.0 / COUNT(dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights
GROUP BY origin
ORDER BY pct_retard DESC;

-- par mois : juillet le pire (29,6 %), septembre le meilleur (13,9 %)
SELECT month,
       ROUND(SUM(dep_delay > 15) * 100.0 / COUNT(dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights
GROUP BY month
ORDER BY pct_retard DESC;

-- par heure : ça augmente dans la journée, 6 % à 5h et 37 % à 21h
SELECT hour,
       ROUND(SUM(dep_delay > 15) * 100.0 / COUNT(dep_delay), 1) AS pct_retard,
       COUNT(*) AS nb_vols
FROM flights
GROUP BY hour
ORDER BY hour;
