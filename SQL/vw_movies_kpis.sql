SELECT
  r.movie_id,
  m.title,
  m.genres,
  m.release_year,
  COUNT(*) AS total_ratings,
  AVG(r.rating) AS avg_rating,
  STDDEV(r.rating) AS std_rating,
  MIN(r.rating_ts) AS first_rating_ts,
  MAX(r.rating_ts) AS last_rating_ts
FROM `netflix-pipeline-brunasantos.netflix_analytical.fact_ratings` r
LEFT JOIN `netflix-pipeline-brunasantos.netflix_analytical.dim_movies` m
  ON m.movie_id = r.movie_id
GROUP BY 1,2,3,4