function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1
	
	% TODO: Calcualte y_interp using the Vandermonde coefficients

  total_points = length(x_interp);           % număr de valori de interpolat
  poly_order = length(coef);                 % numărul de coeficienți (grad + 1)

  y_interp = zeros(total_points, 1);         % inițializare rezultat

  % Parcurgem fiecare punct și evaluăm polinomul
  for idx = 1:total_points
    value = 0; % acumulator pentru rezultat
    base = x_interp(idx);  % valoarea curentă x la care evaluăm
        
    for power = 0:poly_order - 1
      value = value + coef(power + 1) * (base ^ power); % coeficient * x^putere si adunam termenul la rezultat
    end

    y_interp(idx) = value; % salvăm valoarea finală
  end
end
