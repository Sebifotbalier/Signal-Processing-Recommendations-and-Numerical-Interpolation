function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    num_points = length(x);              % numărul de puncte
    V_matrix = zeros(num_points);       % inițializare matrice Vandermonde

    % Construiește matricea Vandermonde: fiecare rând i conține [1, x(i), x(i)^2, ..., x(i)^(n-1)]
    for row = 1:num_points
        for col = 0:num_points - 1
            V_matrix(row, col + 1) = x(row)^col;
        end
    end

    % Rezolvă sistemul V * coef = y pentru coeficienți
    coef = V_matrix \ y(:);             % y(:) asigură coloană
endfunction
