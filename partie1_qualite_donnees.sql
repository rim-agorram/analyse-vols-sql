-- Partie 1 : qualité des données
-- Base : nycflights13 (vols au départ de New York en 2013)

-- je regarde à quoi ressemblent les données
SELECT * FROM flights LIMIT 10;
PRAGMA table_info(flights);
SELECT * FROM airlines;

-- nom de la compagnie à côté de chaque vol
SELECT f.flight, f.origin, f.dest, a.name
FROM flights f
JOIN airlines a ON f.carrier = a.carrier
LIMIT 10;

-- nombre de vols : 336 776
SELECT COUNT(*) FROM flights;

-- vols sans heure de départ (annulés) : 8 255
SELECT COUNT(*) FROM flights WHERE dep_time IS NULL;

-- en % : 2,45 %
SELECT ROUND(SUM(dep_time IS NULL) * 100.0 / COUNT(*), 2)
FROM flights;

-- vols dont l'avion n'est pas dans le registre planes : 52 606
SELECT COUNT(*)
FROM flights f
LEFT JOIN planes p ON f.tailnum = p.tailnum
WHERE p.tailnum IS NULL;

-- dont vols sans immatriculation : 2 512
SELECT COUNT(*) FROM flights WHERE tailnum IS NULL;

-- les autres, par compagnie : surtout MQ (25 395) et AA (22 474)
SELECT f.carrier, COUNT(*) AS nb_vols
FROM flights f
LEFT JOIN planes p ON f.tailnum = p.tailnum
WHERE p.tailnum IS NULL AND f.tailnum IS NOT NULL
GROUP BY f.carrier
ORDER BY nb_vols DESC;

-- valeurs min et max : rien d'impossible mais des valeurs extrêmes
-- (retard jusqu'à 1301 min, vol de 17 miles)
SELECT MIN(dep_delay), MAX(dep_delay),
       MIN(distance), MAX(distance),
       MIN(air_time), MAX(air_time)
FROM flights;
