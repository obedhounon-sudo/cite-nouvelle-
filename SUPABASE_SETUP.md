# Connexion Supabase — Cité Nouvelle

## Configuration déjà ajoutée au code

Le client Supabase est intégré dans `index.html` avec le Project URL déduit du Project Reference fourni et la clé publique publishable. L'application utilise l'authentification e-mail/mot de passe et synchronise la sauvegarde de la ville dans `city_saves`.

La clé publishable est conçue pour être utilisée côté application. Aucune clé `service_role` n'est utilisée.

## Étape indispensable dans le tableau de bord

1. Ouvrir le projet Supabase correspondant à `lspyggjdspnsuvljrrav`.
2. Ouvrir **SQL Editor**.
3. Coller tout le contenu de [supabase/schema.sql](./supabase/schema.sql).
4. Exécuter le script. Il crée les tables `player_profiles` et `city_saves`, active RLS et limite l'accès aux données de chaque compte.
5. Dans **Authentication → Providers → Email**, vérifier que le fournisseur e-mail est activé.

Si la confirmation d'e-mail est activée, l'inscription affiche un message demandant de confirmer l'adresse avant la première connexion. Il faut utiliser une adresse e-mail à laquelle l'utilisateur a accès.

## Fonctionnement

- Identifiant public : 3 à 18 lettres, chiffres ou underscores.
- Authentification : adresse e-mail et mot de passe (8 caractères minimum).
- Sauvegarde : stockage local immédiat et synchronisation cloud différée.
- Restauration : la sauvegarde cloud est chargée après connexion ; une sauvegarde locale existante est envoyée au cloud si le compte n'a pas encore de sauvegarde distante.

## Important

L'intégration est commise dans le dépôt, mais elle ne sera pleinement opérationnelle qu'après exécution du SQL dans le projet Supabase et test d'une inscription/connexion réelle. Les anciens profils locaux ne deviennent pas automatiquement des comptes Supabase : il faut créer un compte en ligne avec une adresse e-mail, puis la sauvegarde locale correspondante peut être importée si elle est encore présente sur l'appareil.
