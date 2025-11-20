function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.
    % 1. Încarcă matricea de ratinguri din fișierul CSV
  mat = read_mat(path);

  % 2. Elimină utilizatorii care au oferit mai puțin de `min_reviews` recenzii
  mat = preprocess(mat, min_reviews);

  % 3. Aplică SVD redus (la `num_features` dimensiuni)
  [~, ~, V] = svds(mat, num_features);  % V conține descrierea temelor

  % 4. Obține vectorul caracteristic al temei preferate
  ref = V(liked_theme, :);

  % 5. Calculează similaritatea cosinus între tema preferată și toate celelalte teme
  sims = zeros(1, size(V, 1));  % vector de similarități
  for i = 1:size(V, 1)
    sims(i) = cosine_similarity(V(i, :)', ref');
  end

  % 6. Sortează temele descrescător după similaritate
  [~, order] = sort(sims, 'descend');

  % 7. Elimină tema preferată din listă (evită recomandarea ei)
  order = order(order ~= liked_theme);

  % 8. Selectează cele mai bune `num_recoms` teme similare
  recoms = order(1:num_recoms);
end
