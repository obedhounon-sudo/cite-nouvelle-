# Cité Nouvelle

**Cité Nouvelle** est un city-builder isométrique jouable sur ordinateur et téléphone. Le jeu fonctionne directement dans le navigateur, sans installation ni dépendance externe.

## Jouer

Ouvre `index.html` dans un navigateur récent. Si GitHub Pages est activé pour ce dépôt, le jeu sera également accessible depuis son URL Pages.

## Construire sa ville

1. Construis une centrale pour produire de l'électricité.
2. Relie tes bâtiments au réseau routier.
3. Développe les zones résidentielles, commerciales et industrielles.
4. Gère les impôts, les dépenses publiques, les services et la pollution.
5. Atteins les objectifs pour gagner des récompenses et faire évoluer ta ville.

## Fonctionnalités

- Carte isométrique et rendu 3D WebGL.
- Commandes tactiles : glisser pour construire, zoom et déplacement à deux doigts.
- Routes, zones urbaines, centrales, parcs, police, pompiers et écoles.
- Simulation de population, emplois, demande RCI, électricité et économie.
- Cycle jour/nuit, véhicules, ombres et calques d'information.
- Sauvegarde automatique locale.
- **Export et import de sauvegarde au format JSON** depuis le menu, pour conserver sa ville ou la transférer vers un autre appareil.

## Sauvegardes

Les sauvegardes automatiques restent dans le stockage du navigateur sur l'appareil utilisé. Pour les transférer, ouvre le menu du jeu et utilise **Exporter ma sauvegarde**. Sur l'autre appareil, choisis **Importer une sauvegarde** et sélectionne le fichier JSON exporté.

## Développement

Le projet est actuellement contenu dans `index.html` et utilise HTML, CSS, JavaScript, Canvas 2D et WebGL. Aucune étape de compilation n'est nécessaire.

## Sauvegardes
- Depuis le menu du jeu, **Exporter ma sauvegarde** télécharge un fichier JSON que tu peux conserver ou transférer.
- **Importer une sauvegarde** restaure une partie exportée sur un autre navigateur ou appareil.
- Les sauvegardes JSON versionnées restent compatibles avec le format local précédent.

## Gestion avancée de la ville
- Donne un nom personnalisé à ta ville depuis le menu.
- Consulte le rapport municipal : population, emplois, bâtiments, accès aux routes, alimentation électrique, services publics et bilan mensuel.
- Des événements aléatoires apparaissent au fil des mois (festival, marché régional, aide écologique, entretien et salon de l'emploi) et influencent le budget.
- Les anciennes sauvegardes sont conservées et complétées automatiquement avec les nouvelles données de ville.
- Le menu propose l'export et l'import de sauvegardes JSON pour transférer une partie.
