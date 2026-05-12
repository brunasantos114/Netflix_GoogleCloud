-- QDO USO CREAT TABLE OS DADOS FICAM ARMAZENADOS DENTRO DO BIG QUERY. O REPLACE EXTERNAL FOI USADO PARA QUE OS DADOS FIQUEM NO GCS E A GENTE CONSULTA DIRETAMENTE NO ARQUIVO DO GCS. QDO EU FOR FAZER UMA CONSULTA, VOU CONSULTAR NO GSV, OU SEJA, EU NAO MOVI DADOS, APENAS LI. NESTE CASO, FICO IMPOSSIBILITADA DE DAR COMANDOS DE INSERT, DELETE, UPDATE, MERGE. MAS USAR DESTA FORMA É O IDEAL PARA DATALAKE, POIS NÃO VOU MEXER NOS DADOS, QUERO APENAS GUARDA-LOS BRUTOS.


--TABLE MOVIES

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_movies`

(
  movieID STRING,
  title STRING,
  genres STRING

)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/movies.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
);

--TABLE user_rating_history

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_user_rating_history`

(
  userID STRING,
  movieID STRING,
  rating STRING,
  tstamp STRING

)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/user_rating_history.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
);


--TABLE user_additional_rating

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_user_additional_rating`

(
  userID STRING,
  movieID STRING,
  rating STRING,
  tstamp STRING

)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/user_additional_rating.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
);


--TABLE movie_elicitation_set

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_movie_elicitation_set`

(
  movieId STRING,
  month_idx STRING,
  source STRING,
  tstamp STRING

)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/movie_elicitation_set.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
);


--TABLE user_recommendation_history

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_user_recommendation_history`

(
  userId STRING,
  tstamp STRING,
  movieId STRING,
  predictedRating STRING
  
)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/user_recommendation_history.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
);


--TABLE belief_data

CREATE OR REPLACE EXTERNAL TABLE `netflix-pipeline-brunasantos`.`netflix_raw`.`raw_belief_data`

(
  userId STRING,
  movieId STRING,
  isSeen STRING,
  watchDate STRING,
  userElicitRating STRING,
  userPredictRating STRING,
  userCertainty STRING,
  tstamp STRING,
  month_idx STRING,
  source STRING,
  systemPredictRating STRING
  
)

OPTIONS (
  format = 'CSV',
  uris = ['gs://brunasantos-netflix-data/bronze/belief_data.csv'],
  --Pular primeira linha
  skip_leading_rows = 1,
  allow_quoted_newlines = TRUE,
  allow_jagged_rows = TRUE
)