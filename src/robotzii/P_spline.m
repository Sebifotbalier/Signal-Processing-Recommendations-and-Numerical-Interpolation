function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients
  % Prealocare vector de rezultate
  y_interp = zeros(size(x_interp));

  % Numărul de segmente (n intervale => n+1 puncte)
  num_segments = length(x) - 1;

  % Află, pentru fiecare x_interp(i), în ce segment se află
  segment_indices = interp1(x, 1:length(x), x_interp, 'previous');

  for k = 1:length(x_interp)
      % Corectare dacă se iese din ultimul interval (limita superioară)
      if segment_indices(k) > num_segments
        segment_indices(k) = num_segments;
      end

      % Poziția de start în vectorul coeficienților
      offset = (segment_indices(k) - 1) * 4;

      % Extrage coeficienții spline-ului pentru segmentul curent
      a = coef(offset + 1);
      b = coef(offset + 2);
      c = coef(offset + 3);
      d = coef(offset + 4);

      % Distanța de la x_interp(k) la capătul stâng al segmentului
      delta = x_interp(k) - x(segment_indices(k));

      % Aplică formula polinomului cubic
      y_interp(k) = a + b * delta + c * delta^2 + d * delta^3;
  end
end
