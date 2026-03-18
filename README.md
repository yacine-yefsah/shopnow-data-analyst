# Projet Data Analyst — Analyse des Ventes ShopNow E-Commerce

## Contexte

ShopNow est une entreprise e-commerce française opérant sur 3 canaux de vente (Web, Mobile, Marketplace) avec une base de 5 000 clients actifs. Ce projet répond à une problématique métier concrète : identifier les causes d'une chute de chiffre d'affaires de 18% au Q3 2023 et formuler des recommandations actionnables.

## Objectifs

- Nettoyer et structurer des données brutes volontairement corrompues
- Réaliser une analyse exploratoire complète (EDA)
- Identifier les causes de la chute de CA au Q3 2023
- Segmenter la base clients via une analyse RFM
- Présenter les résultats dans un dashboard interactif

## Stack Technique

| Outil | Usage |
|---|---|
| Python (Pandas, Matplotlib, Seaborn) | Génération et analyse des données |
| Google BigQuery | Stockage et nettoyage SQL |
| Google Looker Studio | Dashboard interactif |
| Google Colab | Environnement de développement |

## Structure du Projet
```
shopnow-data-analyst/
├── 01_generation_donnees.ipynb   # Génération des données brutes avec anomalies
├── 02_analyse_eda.ipynb          # Analyse exploratoire et segmentation RFM
├── nettoyage_shopnow.sql         # Scripts SQL de nettoyage BigQuery
└── dashboard_shopnow.pdf         # Apercu du dashboard Looker Studio
```

## Données

Les données ont été générées synthétiquement avec des anomalies intentionnelles :

- 5 200 clients (dont 200 doublons)
- 500 produits (dont prix aberrants et catégories mal orthographiées)
- 50 500 commandes (dont doublons, dates incohérentes, quantités négatives)
- Chute de CA de -18% intégrée au Q3 2023 (juillet-septembre 2023)

## Résultats de l'Analyse

### Causes de la chute Q3 2023

| Axe | Constat |
|---|---|
| Catégories | Livres (-19%) et Beauté (-16%) les plus touchés |
| Segments | Clients Premium (-13.5%) et Standard (-12.3%) ont décroché |
| Canaux | Chute uniforme sur tous les canaux — problème global |
| Retours | Taux de retour 20.5% vs benchmark secteur 15% |

### Segmentation RFM

| Segment | Clients | CA Moyen |
|---|---|---|
| Champions | 1 296 | 10 026 EUR |
| Fideles | 1 258 | 7 785 EUR |
| A developper | 1 162 | 5 989 EUR |
| A risque | 891 | 4 791 EUR |
| Perdus | 393 | 3 539 EUR |

### Recommandations

1. Campagne de reactivation urgente sur 891 clients a risque — potentiel recupere : 1 280 634 EUR
2. Audit qualite produits pour reduire le taux de retour de 20.5% a 15%
3. Programme de fidelite pour proteger les 1 296 clients Champions
4. Investigation approfondie sur les categories Livres et Beaute

## Dashboard

Le dashboard interactif Looker Studio (3 pages) est disponible ici : [https://lookerstudio.google.com/reporting/fed7a791-69fb-4b2b-9f3e-c9a090142430]

Il presente :
- Page 1 : KPIs generaux et evolution du CA par trimestre
- Page 2 : Analyse de la chute Q3 2023 par categorie, segment et canal
- Page 3 : Segmentation RFM et recommandations clients

## Auteur

Projet realise dans le cadre d'un apprentissage autonome de la Data Analyse.
