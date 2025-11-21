function w = projection_beamformer(S_d, S_J)
    Pj = S_J * inv(S_J' * S_J) * S_J';
    w = (eye(size(Pj)) - Pj) * S_d;   % projection
end