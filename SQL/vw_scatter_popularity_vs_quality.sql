SELECT
  movie_id,
  title,
  genres,
  release_year,
  total_ratings,
  avg_rating
FROM `netflix-pipeline-brunasantos.netflix_analytical.vw_movies_kpis`
WHERE total_ratings >= 50