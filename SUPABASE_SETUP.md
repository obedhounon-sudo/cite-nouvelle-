# Connexion Supabase — Cité Nouvelle

Le code actuel conserve encore les comptes et les sauvegardes dans le stockage local du téléphone. Le schéma de base de données préparé ici est le point de départ pour les comptes en ligne et la synchronisation.

## Mise en place

1. Créer un projet sur https://supabase.com/dashboard.
2. Ouvrir **SQL Editor**, coller le contenu de [supabase/schema.sql](./supabase/schema.sql), puis exécuter le script.
3. Dans **Project Settings → API**, récupérer l'URL du projet et la clé publique **anon** (ou **publishable**).
4. Ne jamais mettre la clé **service_role** dans l'application, le dépôt ou un APK.

## Tables

- `player_profiles` : nom public associé à l'utilisateur authentifié.
- `city_saves` : sauvegarde JSON de la ville, une ligne par utilisateur.

La sécurité au niveau des lignes (RLS) est activée : chaque utilisateur authentifié ne peut lire et modifier que ses propres données.

## État de l'intégration

Ce commit prépare uniquement le schéma SQL. Il ne crée pas le projet Supabase, ne déploie pas le schéma et ne remplace pas encore l'authentification locale dans `index.html`. Ces étapes nécessitent l'URL et la clé publique du projet, puis une compilation et un test sur Android.
