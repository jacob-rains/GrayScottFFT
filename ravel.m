% ravel.m: Helper function that converts vectors to 2-D square arrays
%
% Copyright (C) 2026  Jacob Rains
%
% This program is free software: you can redistribute it and/or modify
% it under the terms of the BSD 3-Clause License.
function u = ravel(u)
    % Only works to create square arrays
    N = sqrt(length(u));
    if floor(N) ~= N
        return;
    end
    N = floor(N);
    u = reshape(u, N, N);
end
