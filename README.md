# HisabPro Landing Page

## Structure
```
clarify-landing/
  index.html          → Site complet (une seule page)
  config.json         → Configuration dynamique (textes, tarifs, démos)
  supabase_leads.sql  → SQL à lancer dans Supabase pour la table leads
  README.md           → Ce fichier
```

## Déploiement sur Vercel (5 minutes)

1. Créez un repo GitHub avec ces fichiers
2. Allez sur vercel.com → New Project → Import depuis GitHub
3. Framework : **Other** (pas de build step nécessaire)
4. Deploy → vous obtenez une URL https://xxx.vercel.app

## Déploiement sur Railway

1. Créez un repo GitHub
2. Railway → New → Deploy from GitHub
3. Ajoutez un fichier `railway.json` : `{"build": {"builder": "NIXPACKS"}}`

## Personnalisation

**Tout se modifie dans `config.json` :**
- `site` : nom, tagline, contact
- `rubriques` : fonctionnalités affichées
- `tarifs` : plans et prix en MAD
- `demos` : fichiers de démo simulée et leurs résultats

## Table Supabase

Lancez `supabase_leads.sql` dans SQL Editor → les demandes de démo
sont stockées dans la table `leads_demo`.

Consultez vos leads dans Supabase Dashboard → Table Editor → leads_demo.
