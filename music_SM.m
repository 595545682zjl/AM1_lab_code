function [Z, theta] = music(array, Rxx, numofsources, numof_elements_in_subarray)

    % Eigen decomposition
    [E, D] = eig(Rxx);
    [d, idx] = sort(diag(D), 'descend');
    Es = E(:, idx(1:numofsources));
    En = E(:, idx(numofsources+1:end));
    
    % Degrees to scan
    theta = 0:180;
    Z = zeros(size(theta));

    for k = 1:length(theta)
        S = spv(array, [theta(k), 0]); 
        S = S(1:numof_elements_in_subarray);
        Z(k) = 1 / (S' * (En * En') * S);
    end
    Z = 10 * log10(Z); % Convert to dB scale
end
