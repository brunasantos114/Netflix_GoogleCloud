
--========================================================
-- DIM_MOVIES
--========================================================


CREATE OR REPLACE TABLE `netflix-pipeline-brunasantos`.`netflix_analytical`.`dim_movies` AS
SELECT
  SAFE_CAST(movieID AS INT64) AS movie_id,
  CAST(title as STRING) AS title,
  CAST(genres as STRING) AS genres,
  --Extraindo o ano do titulo do filme e colocando a colina como inteiro
  SAFE_CAST (REGEXP_EXTRACT(CAST(title AS STRING), r'\((\d{4})\)\s*$') AS INT64) AS release_year
FROM `netflix-pipeline-brunasantos.netflix_raw.raw_movies`;


--========================================================
-- FACT_RATINGS
--========================================================

CREATE OR REPLACE TABLE `netflix-pipeline-brunasantos`.`netflix_analytical`.`dim_movies` AS

WITH all_ratings AS (

  SELECT
    SAFE_CAST(NULL IF(userId, ))




)