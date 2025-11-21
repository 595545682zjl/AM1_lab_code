function [kAIC, kMDL, AICvals, MDLvals] = aic_mdl_estimate(Rxx, N)
% AIC_MDL_ESTIMATE  Estimate number of sources using AIC and MDL (Wax&Kailath)
%   Inputs:
%       Rxx - MxM sample covariance matrix
%       N   - number of snapshots used to form Rxx
%   Outputs:
%       kAIC  - estimated number of sources by AIC (argmin)
%       kMDL  - estimated number of sources by MDL (argmin)
%       AICvals - vector of AIC(k) for k = 0:(M-1)
%       MDLvals - vector of MDL(k) for k = 0:(M-1)
%
% Reference: Wax and Kailath, "Detection of Signals by Information Theoretic Criteria"
%
    % check
    [M1, M2] = size(Rxx);
    if M1~=M2
        error('Rxx must be square');
    end
    M = M1;

    % eigenvalues (descending)
    lambda = sort(real(eig(Rxx)), 'descend');

    % preallocate
    Kmax = M-1;
    AICvals = zeros(1, Kmax+1);
    MDLvals = zeros(1, Kmax+1);

    for k = 0:Kmax
        m_k = M - k;             % number of "noise" eigenvalues
        if m_k == 0
            % no noise subspace — undefined; set big values
            AICvals(k+1) = Inf;
            MDLvals(k+1) = Inf;
            continue;
        end

        % small-eigenvalues subset
        lambdas_small = lambda(k+1+0 : end);  % indices k+1 .. M

        % numeric safety: if any are <=0, set tiny positive
        lambdas_small(lambdas_small <= 0) = eps;

        % geometric mean (use log to avoid underflow)
        log_g = mean(log(lambdas_small));   % log of geometric mean
        g = exp(log_g);

        % arithmetic mean
        a = mean(lambdas_small);

        % phi = g/a; compute log phi robustly
        log_phi = log_g - log(a);

        % likelihood term: -N*(M-k)*ln(phi)  (note ln(phi)<=0 so term >=0)
        L = -N * m_k * log_phi;

        % AIC and MDL (Wax & Kailath)
        AICvals(k+1) = 2 * L + 2 * k * (2*M - k);
        MDLvals(k+1) = L + 0.5 * k * (2*M - k) * log(N);
    end

    % find minimizers (choose smallest k if ties)
    [~, kAIC] = min(AICvals);
    kAIC = kAIC - 1;
    [~, kMDL] = min(MDLvals);
    kMDL = kMDL - 1;
end
