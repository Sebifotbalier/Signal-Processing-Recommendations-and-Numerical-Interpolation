function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)

  num_segments = length(x) - 1; % numărul de intervale (n)
  num_eq = 4 * num_segments; % fiecare segment are 4 coeficienți (a, b, c, d)

  A = zeros(num_eq, num_eq); % matricea sistemului liniar
  b = zeros(num_eq, 1); % vectorul termenilor liberi
  row = 1; % contor pentru rândurile din A
	% TOOD 1: si(xi) = yi, i = 0 : n - 1

  % impunem ca spline-ul să treacă prin punctele inițiale x(i
  for i = 1:num_segments
    col = (i - 1) * 4 + 1; % poziția coeficientului ai
    A(row, col) = 1;  % si(xi) = ai
    b(row) = y(i); % egal cu valoarea yi
    row = row + 1;
  end
	% TODO 2: s_n-1(xn) = yn

  % ultimul punct de interpolare trebuie să aparțină ultimului segment
  h = x(end) - x(end - 1); % lungimea ultimului interval
  idx = (num_segments - 1) * 4 + 1;
  A(row, idx : idx + 3) = [1, h, h^2, h^3]; % s_{n-1}(x_n)
  b(row) = y(end);
  row = row + 1;

	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1
  for i = 1:num_segments - 1
    h = x(i + 1) - x(i);
    A(row, (i - 1) * 4 + (1:4)) = [1, h, h^2, h^3]; % valoarea lui s_i în x_{i+1}
    A(row, i * 4 + 1) = -1; % valoarea lui s_{i+1} în același punct
    b(row) = 0;
    row = row + 1;
  end

	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1
  for i = 1:num_segments - 1
    h = x(i + 1) - x(i);
    A(row, (i - 1) * 4 + (2:4)) = [1, 2 * h, 3 * h^2]; % derivata s_i
    A(row, i * 4 + 2) = -1; % derivata s_{i+1}
    b(row) = 0;
    row = row + 1;
  end

	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1
  for i = 1:num_segments - 1
    h = x(i + 1) - x(i);
    A(row, (i - 1) * 4 + (3:4)) = [2, 6 * h]; % a doua derivată s_i
    A(row, i * 4 + 3) = -2; % a doua derivată s_{i+1}
    b(row) = 0;
    row = row + 1;
  end

	% TODO 6: s0''(x0) = 0
  A(row, 3) = 2;
  b(row) = 0;
  row = row + 1;

	% TODO 7: s_n-1''(x_n) = 0
  h = x(end) - x(end - 1);
  A(row, (num_segments - 1) * 4 + (3:4)) = [2, 6 * h];
  b(row) = 0;

	% Solve the system of equations
  coef=A\b;
end
