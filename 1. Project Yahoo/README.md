📊 Yahoo Finance Data Pipeline – Azure Project

🚀 Contexte

Ce projet met en place un pipeline de données de bout-en-bout sur Azure, en utilisant des données financières issues de l’API Yahoo Finance.

L’objectif est de simuler un projet réel de Data Engineering et de pratiquer les outils demandés dans les offres d’emploi (ADF, Databricks, Synapse, CI/CD).

🎯 Objectifs du projet

Télécharger automatiquement les cours boursiers de 5 actions issues de 3 secteurs différents sur les 4 dernières années.

    - Stocker les données dans Azure Data Lake Storage (ADLS).
    - Créer un pipeline d’ingestion avec Azure Data Factory (ADF).
    - Nettoyer et transformer les données avec Azure Databric(Pypark).- Charger les données transformées dans Azure Synapse Analytics.
    - Créer des analyses et KPIs financiers (moyennes, tendance sectorielles, comparaison des rendements).
    - Automatiser le déploiement avec CI/CD (Azure DevOps ou GitHub Actions).

Visualiser les résultats dans Power BI (optionnel).

🏗️ Architecture
Yahoo Finance API → Azure Data Factory → ADLS (Raw) → Databricks (PySpark) → ADLS (Processed) → Synapse (SQL) → Power BI

🔹 Jeux de données

Source : Yahoo Finance
 via la librairie Python yfinance.

Période : 4 dernières années (données quotidiennes).

Actions utilisées :

Technologie

Apple (AAPL)

Microsoft (MSFT)

Finance

JPMorgan Chase (JPM)

Bank of America (BAC)

Énergie

ExxonMobil (XOM)

📂 Organisation des données (ADLS)

/raw → données brutes JSON/CSV depuis Yahoo Finance.

/processed → données nettoyées et enrichies (parquet).

/curated → tables finales prêtes pour l’analyse et la visualisation.

⚙️ Étapes principales
1. Extraction (Python)

Script extract_yahoo.py utilisant yfinance pour télécharger les 5 actions sur 4 ans.

Exemple de colonnes extraites :

Date, Ticker, Sector, Open, High, Low, Close, Adj Close, Volume.

Sauvegarde en CSV → upload dans ADLS/raw.

2. Ingestion (ADF)

Pipeline ADF planifié pour copier automatiquement les fichiers CSV dans ADLS/raw.

Paramétrage dynamique pour plusieurs tickers/secteurs.

3. Transformation (Databricks)

Notebook PySpark pour :

Nettoyer et uniformiser les données.

Ajouter des colonnes calculées (variation journalière, rendement cumulé, volatilité).

Agréger les données par secteur et période (jour, mois, année).

Sauvegarder en parquet dans ADLS/processed.

4. Modélisation (Synapse)

Charger les données transformées dans Azure Synapse Analytics.

Construire un schéma en étoile :

fact_stock_prices (cours journaliers).

dim_tickers (infos actions).

dim_date (calendrier).

dim_sector (secteur d’activité).

5. Analyses

Exemples de KPIs :

Évolution du prix moyen par secteur.

Comparaison Apple vs Microsoft.

Rendement cumulé par action sur 4 ans.

Volatilité mensuelle par secteur.

6. Visualisation (Power BI - optionnel)

Dashboard interactif connecté à Synapse :

Graphiques d’évolution des prix.

Comparaison entre secteurs.

Rendements cumulés.

7. CI/CD

Versionner le code dans GitHub.

Pipeline CI/CD (Azure DevOps / GitHub Actions) pour :

Déployer les pipelines ADF.

Déployer les notebooks Databricks.

✅ Résultats attendus

Un pipeline automatisé qui extrait, stocke, transforme et expose les données boursières.

Des tables analytiques sectorielles dans Synapse.

Un dashboard (optionnel) permettant de visualiser :

L’évolution des cours sur 4 ans.

Les performances par secteur.

La comparaison entre entreprises.

📌 Compétences couvertes

Azure Data Factory : ingestion & orchestration.

Azure Data Lake : stockage.

Azure Databricks (PySpark) : traitement distribué.

Azure Synapse : modélisation et SQL analytique.

CI/CD (Azure DevOps / GitHub Actions) : déploiement automatisé.

Power BI : visualisation.

🛠️ Pré-requis

Compte Azure Free (200$ crédit).

Python 3.8+ avec : yfinance, pandas, pyspark.

GitHub ou Azure DevOps pour CI/CD.

Power BI Desktop (optionnel).
