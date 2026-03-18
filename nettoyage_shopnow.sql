
-- ============================================================
-- SHOPNOW E-COMMERCE — SCRIPTS DE NETTOYAGE
-- Auteur : Projet Data Analyst
-- Date   : 2024
-- ============================================================

-- ÉTAPE 1 : Créer le dataset propre
-- (à faire manuellement dans BigQuery)
-- CREATE SCHEMA shopnow_clean;

-- ============================================================
-- TABLE 1 : clients_clean
-- ============================================================
CREATE OR REPLACE TABLE `shopnow_clean.clients_clean` AS
WITH dedup AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY client_id ORDER BY date_inscription) AS rn
  FROM `shopnow_raw.clients_raw`
),
sans_doublons AS (SELECT * EXCEPT(rn) FROM dedup WHERE rn = 1)
SELECT
  client_id, nom, prenom,
  COALESCE(email, 'inconnu@email.com') AS email,
  CASE
    WHEN UPPER(pays) IN ('FRANCE', 'FR') THEN 'FR'
    WHEN UPPER(pays) IN ('BELGIQUE', 'BE') THEN 'BE'
    WHEN UPPER(pays) IN ('ESPAGNE', 'ES', 'SPAIN') THEN 'ES'
    ELSE 'Autre'
  END AS pays,
  COALESCE(segment, 'Non renseigné') AS segment,
  date_inscription,
  CASE WHEN nps_score BETWEEN 0 AND 10 THEN nps_score ELSE NULL END AS nps_score
FROM sans_doublons;

-- ============================================================
-- TABLE 2 : produits_clean
-- ============================================================
CREATE OR REPLACE TABLE `shopnow_clean.produits_clean` AS
SELECT
  produit_id,
  nom_produit,
  CASE
    WHEN LOWER(categorie) IN ('electronique', 'électronique', 'elcetronique') THEN 'Électronique'
    WHEN LOWER(categorie) IN ('vêtements', 'vetements')                       THEN 'Vêtements'
    WHEN LOWER(categorie) IN ('maison')                                       THEN 'Maison'
    WHEN LOWER(categorie) IN ('sport')                                        THEN 'Sport'
    WHEN LOWER(categorie) IN ('beauté', 'beaute')                             THEN 'Beauté'
    WHEN LOWER(categorie) IN ('livres')                                       THEN 'Livres'
    ELSE 'Autre'
  END AS categorie,
  CASE
    WHEN prix <= 0 OR prix >= 9999 THEN NULL
    ELSE prix
  END AS prix,
  COALESCE(stock, 0) AS stock,
  fournisseur
FROM `shopnow_raw.produits_raw`
WHERE produit_id IS NOT NULL;

-- ============================================================
-- TABLE 3 : commandes_clean
-- ============================================================
CREATE OR REPLACE TABLE `shopnow_clean.commandes_clean` AS
WITH dedup AS (
  SELECT *,
    ROW_NUMBER() OVER (PARTITION BY commande_id ORDER BY date_commande) AS rn
  FROM `shopnow_raw.commandes_raw`
),
sans_doublons AS (SELECT * EXCEPT(rn) FROM dedup WHERE rn = 1)
SELECT
  commande_id, client_id, produit_id,
  date_commande, date_livraison,
  CASE WHEN quantite <= 0 THEN NULL ELSE quantite END AS quantite,
  CASE WHEN montant <= 0 OR montant >= 99999 THEN NULL ELSE montant END AS montant,
  CASE
    WHEN LOWER(region) IN ('île-de-france', 'idf')             THEN 'Île-de-France'
    WHEN LOWER(region) IN ('normandie')                         THEN 'Normandie'
    WHEN LOWER(region) IN ('paca', "provence-alpes-côte d'azur") THEN 'PACA'
    WHEN LOWER(region) IN ('bretagne')                          THEN 'Bretagne'
    WHEN LOWER(region) IN ('occitanie')                         THEN 'Occitanie'
    ELSE 'Autre'
  END AS region,
  CASE
    WHEN LOWER(statut) IN ('livré', 'livre')   THEN 'Livré'
    WHEN LOWER(statut) IN ('en cours')         THEN 'En cours'
    WHEN LOWER(statut) IN ('annulé', 'annule') THEN 'Annulé'
    WHEN LOWER(statut) IN ('retourné')         THEN 'Retourné'
    ELSE 'Autre'
  END AS statut,
  COALESCE(canal, 'Inconnu') AS canal,
  CASE WHEN date_livraison < date_commande THEN TRUE ELSE FALSE END AS date_incoherente
FROM sans_doublons
WHERE date_livraison >= date_commande;
