function signal = apply_reverb(signal, impulse_response)
  % Asigură că răspunsul la impuls este mono
  ir_mono = stereo_to_mono(impulse_response);

  % Efectuează convoluția în frecvență între semnal și IR
  wet_signal = fftconv(signal, ir_mono);

  % Normalizează semnalul rezultat pentru a preveni clipping-ul
  peak_val = max(abs(wet_signal));
  if peak_val > 0
    signal = wet_signal / peak_val;
  else
    signal = wet_signal;
  end
end
