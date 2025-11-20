function [S f t] = spectrogram(signal, fs, window_size)
	S = 0;
  f = 0;
  t = 0;

  % Lungimea totală a semnalului
  total_len = length(signal);

  % Numărul total de ferestre complete care încap în semnal
  num_frames = floor(total_len / window_size);

  % Inițializare matrice pentru spectrogramă (amplitudini)
  S = zeros(window_size, num_frames);

  % Construiește vectorul de frecvență corespunzător FFT-ului
  f = (0:window_size - 1)' * (fs / (2 * window_size));

  % Calculează vectorul de timp pentru fiecare segment analizat
  t = (0:num_frames - 1)' * (window_size / fs);

  % Fereastră Hann pentru atenuarea marginilor fiecărui segment
  w = hanning(window_size);

  % Parcurge fiecare fereastră și calculează spectrul de amplitudine
  for k = 1:num_frames
      % Indicii de început și sfârșit pentru fereastra curentă
      idx_start = (k - 1) * window_size + 1;
      idx_stop = idx_start + window_size - 1;

      % Extrage segmentul de semnal curent
      segment = signal(idx_start:idx_stop);

      % Aplică fereastra Hann pe segment
      modulated = segment .* w;

      % Calculează FFT-ul cu zero-padding (dublarea rezoluției)
      spectrum = fft(modulated, 2 * window_size);

      % Salvează doar partea pozitivă a spectrului (magnitudine)
      S(:, k) = abs(spectrum(1:window_size));
  end
end
