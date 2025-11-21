function w = beamformer(Rxx, C, f)

    Rinv = inv(Rxx);
    w = Rinv * C * ((C' * Rinv * C) \ f);
    
end