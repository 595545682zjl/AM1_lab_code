function Rxx_smooth = SM(numof_subarray,numof_elements_in_subarray, Rxx)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
    Rxx_smooth = zeros(numof_elements_in_subarray, numof_elements_in_subarray);
    for i = 1:numof_subarray
        Ri = Rxx(i:i+numof_elements_in_subarray-1, i:i+numof_elements_in_subarray-1);
        Rxx_smooth = Rxx_smooth + Ri;
    end
    Rxx_smooth = Rxx_smooth / numof_subarray;
end

