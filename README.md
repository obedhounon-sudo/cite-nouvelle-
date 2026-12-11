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

## Développement manuel des bâtiments
- Sélectionne une zone résidentielle, commerciale ou industrielle pour consulter son niveau et ses caractéristiques.
- Le bouton **Améliorer** permet de faire passer directement le bâtiment au niveau supérieur, jusqu'au niveau 3.
- Les coûts sont progressifs : 250 F, 700 F puis 1 600 F.
- Une amélioration exige un accès routier, une alimentation électrique et une trésorerie suffisante.
- La population, les emplois, le bonheur et le rendu du bâtiment sont recalculés après chaque amélioration.

## Simulation des habitants
Cité Nouvelle intègre désormais un indicateur de bonheur calculé à partir de plusieurs facteurs de la ville :
- accès aux routes et alimentation électrique ;
- proximité des services de police, de pompiers et d'éducation ;
- valeur du terrain et espaces verts ;
- pollution et niveau des impôts.

Le bonheur moyen des habitants est visible dans le tableau de bord et le rapport municipal. Il influence aussi les possibilités de développement des zones résidentielles. Un nouveau calque permet de repérer les secteurs où les habitants sont satisfaits ou mécontents (vert, jaune, rouge).

Cette évolution s'inspire des principes généraux des jeux de simulation urbaine : les infrastructures, les services, l'économie et la qualité de vie doivent fonctionner ensemble.

### Circulation et embouteillages
- Le jeu estime la pression de circulation autour des routes à partir des zones résidentielles, commerciales et industrielles voisines.
- Le calque « Circulation » colore les routes selon leur niveau de fréquentation : vert, jaune ou rouge.
- Les routes très fréquentées diminuent le bonheur des habitants proches, ce qui rend l'organisation des quartiers et du réseau routier plus importante.

### Services municipaux évolutifs
Le menu « Services municipaux » permet de régler sur trois niveaux quatre politiques de ville : eau potable, collecte des déchets, santé publique et transports collectifs. Chaque niveau entraîne un coût mensuel clairement affiché. Ces investissements améliorent progressivement le bonheur, soutiennent la croissance de certains quartiers, réduisent l'effet de la pollution ou atténuent la congestion. Les niveaux sont conservés dans les sauvegardes et apparaissent dans le rapport municipal.

### Orientations stratégiques
La mairie peut choisir une orientation équilibrée, écologique, commerciale ou industrielle. Cette stratégie modifie les avantages de développement et de qualité de vie des quartiers concernés. Elle est sauvegardée avec la partie et visible dans le rapport municipal.

### Banque municipale et gestion des crises
- La banque municipale permet d'emprunter par tranches de 5 000 F, dans la limite d'un plafond qui dépend de la population.
- La dette entraîne des intérêts de 2 % par mois. Le maire peut rembourser par tranches de 1 000 F depuis le menu.
- Des crises aléatoires peuvent survenir : orages, crues saisonnières, épisodes sanitaires et canicules. Leur coût dépend de la taille de la ville et de ses services de prévention et de santé.
- Une crise affecte temporairement le bonheur des habitants. Le rapport municipal indique si la ville est en période de rétablissement.

### Progression et trophées
- Neuf trophées permanents récompensent les étapes importantes : croissance démographique, espaces verts, services essentiels, bonheur, finances et énergie solaire.
- Chaque trophée est attribué une seule fois et verse automatiquement une récompense. La progression est sauvegardée et affichée dans le menu ainsi que dans le rapport municipal.

### Quartiers et statistiques locales
- Le rapport municipal découpe automatiquement la carte en quatre quartiers : nord-ouest, nord-est, sud-ouest et sud-est.
- Chaque quartier présente sa population, ses emplois, son bonheur moyen et le nombre de zones bâties. Ces indicateurs aident à repérer les secteurs qui progressent moins vite.


## Comptes et connexion
- Création d'un profil et connexion avec identifiant et mot de passe.
- Les mots de passe sont dérivés avec PBKDF2-SHA-256 et un sel unique ; ils ne sont pas enregistrés en clair.
- Chaque profil possède sa propre sauvegarde locale et peut se déconnecter depuis le menu.
- **Limite :** le jeu reste une application statique sans serveur. Les profils restent sur le navigateur et l'appareil utilisés ; la connexion depuis un autre téléphone et la synchronisation en ligne nécessiteront un service d'authentification et une base de données hébergés.


### Carte des quartiers
- Un sixième calque colore la carte en quatre secteurs (nord-ouest, nord-est, sud-ouest et sud-est).
- Les couleurs facilitent le repérage visuel des zones, en complément des statistiques par quartier du rapport municipal.


### Conseiller municipal et historique
- Le rapport municipal propose des conseils prioritaires selon l'accès aux routes, l'électricité, le bonheur, le budget, la dette, les espaces verts et les transports.
- L'historique conserve les 12 derniers mois simulés : population, bonheur, trésorerie et variation du budget.
- Les anciennes sauvegardes restent compatibles ; l'historique commence à se remplir après les prochains mois de jeu.
