function x = oscillator(freq, fs, dur, A, D, S, R)
  x = 0;

  % Timp discretizat
  t = 0 : 1/fs : dur - 1/fs; 
  total_samples = length(t);

  % Semnal sinusoidal de bază (oscilator armonic)
  base = sin(2 * pi * freq * t);

  % Calculează numărul de eșantioane pentru fiecare fază ADSR
  samples_A = round(A * fs);
  samples_D = round(D * fs);
  samples_R = round(R * fs);
  samples_S = max(0, total_samples - samples_A - samples_D - samples_R);

  % Generare fereastră ADSR
  attack = linspace(0, 1, samples_A);              % urcare spre amplitudine maximă
  decay = linspace(1, S, samples_D);               % scădere spre nivelul de sustain
  sustain = S * ones(1, samples_S);                % menține nivel constant
  release = linspace(S, 0, samples_R);             % scade la zero

  adsr = [attack, decay, sustain, release];        % concatenează etapele

  % Ajustare lungime dacă e nevoie (zero-padding sau tăiere)
  diff = total_samples - length(adsr);
  if diff > 0
    adsr = [adsr, zeros(1, diff)];
  elseif diff < 0
    adsr = adsr(1:total_samples);
  end

  % Aplică forma ADSR peste semnalul sinusoidal
  x = (base .* adsr).';
end
