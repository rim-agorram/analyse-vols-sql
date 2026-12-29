# Analyse des retards de vols à New York (2013) avec SQL

Pour m'entraîner en SQL sur de vraies données, j'ai pris tous les vols partis des aéroports de New York en 2013 (un peu plus de 336 000) et j'ai voulu savoir d'abord si les données étaient fiables, puis d'où venaient les retards. Les données viennent du jeu public nycflights13 (vols, compagnies, avions, aéroports et météo) et j'ai fait toutes les requêtes sur SQLite.

## 1. Est-ce que les données sont fiables ?

En regardant les données, je me suis rendu compte que 8 255 vols n'avaient pas d'heure de départ, ce sont des vols annulés (2,45 %), donc je les ai enlevés quand j'ai calculé les retards. J'ai aussi vu que 52 606 vols avaient un avion qu'on ne retrouve pas dans le registre des avions, et en creusant, presque tous viennent de deux compagnies, Envoy Air et American Airlines, qui ont l'air d'utiliser un numéro interne au lieu de la vraie immatriculation. Je n'ai pas trouvé de valeur impossible, juste quelques valeurs bizarres comme un retard de presque 22 heures.

Requêtes : `partie1_qualite_donnees.sql`

## 2. D'où viennent les retards ?

J'ai considéré qu'un vol est en retard quand il a plus de 15 minutes de retard. Parmi les grandes compagnies, c'est ExpressJet qui a le plus de vols en retard (31,4 %), et la plus ponctuelle change selon ce qu'on regarde : US Airways si on prend le pourcentage de vols en retard, American Airlines si on prend le retard moyen. Côté aéroports c'est Newark le pire (24,6 %), et pour les mois je pensais que ce serait décembre mais c'est juillet (29,6 %), alors que septembre est le meilleur (13,9 %). Ce qui m'a le plus marquée c'est l'heure : seulement 6 % des vols de 5h sont en retard contre 37 % de ceux de 21h, parce que les retards s'accumulent au cours de la journée.

Requêtes : `partie2_ponctualite.sql`

## 3. Et la météo ?

J'ai relié chaque vol à la météo de son aéroport au même moment. Quand il pleut, 39,2 % des vols partent en retard contre 20,3 % quand il fait sec, et c'est aussi plus élevé quand la visibilité est mauvaise (33,1 %) ou qu'il y a beaucoup de vent (26,7 %). Par contre la météo n'explique pas tout, puisqu'un vol sur cinq part quand même en retard par beau temps.

Requêtes : `partie3_meteo.sql`

## Ce que j'en retiens

Ce projet m'a surtout appris à vérifier les données avant de les analyser et à ne pas me fier à un seul chiffre, et si je devais donner un conseil, ce serait de prendre plutôt un vol le matin et d'éviter l'été.

Rim Agorram, Master Projets Informatiques et Stratégie d'Entreprise, Université Paris Cité
