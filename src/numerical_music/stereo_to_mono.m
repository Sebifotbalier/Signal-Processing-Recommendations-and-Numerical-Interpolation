function mono = stereo_to_mono(stereo)
  mono = stereo;
  mono = mean(mono, 2);  % calculează media valorilor de pe fiecare rând (medie pe coloane)

  % Normalize
  mono = mono / max(abs(mono));
end
