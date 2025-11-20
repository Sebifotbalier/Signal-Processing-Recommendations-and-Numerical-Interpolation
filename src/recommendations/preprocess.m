function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
  % Număr de recenzii nenule pentru fiecare utilizator
  review_counts = sum(mat > 0, 2);  % sum pe linii

  % Selectează doar utilizatorii care au suficient de multe recenzii
  valid_users = review_counts >= min_reviews;

  % Matricea filtrată cu utilizatori valizi
  reduced_mat = mat(valid_users, :);
end
