function signal = high_pass(signal, fs, cutoff_freq)
    % Transformă semnalul într-un vector coloană
    signal = signal(:); 
    len = length(signal);

    % Obține spectrul frecvențial
    spectrum = fft(signal);

    % Construiește axa frecvențelor discrete
    freqs = linspace(0, fs, len);

    % Creează o mască logică pentru filtrul trece-sus
    pass = ones(len, 1);
    pass(freqs < cutoff_freq | freqs > fs - cutoff_freq) = 0;

    % Aplică simetria conjugată necesară FFT-urilor reale
    for i = 1:floor(len / 2)
        if pass(i) == 0
            pass(len - i + 1) = 0;
        end
    end

    % Filtrare spectrală
    filtered = spectrum .* pass;

    % Reconstruiește semnalul prin transformata inversă
    signal = ifft(filtered);

    % Normalizează semnalul doar dacă nu este nul
    peak = max(abs(signal));
    if peak > 0
        signal = signal / peak;
    end
end
