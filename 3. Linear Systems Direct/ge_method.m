function x = ge_method(a, b)
% Solves a system of linear equations using Gaussian elimination.
%
% x = ge_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

% Create augmented matrix
aug = [a, b];

% Forward elimination
for j = 1:n-1
    for i = j+1:n
        if aug(j, j) == 0
            error('Zero pivot element.');
        end
        m = aug(i, j) / aug(j, j);
        aug(i, :) = aug(i, :) - m * aug(j, :);
    end
end

% Back substitution
x = zeros(n, 1);
for i = n:-1:1
    if aug(i, i) == 0
        error('Matrix is singular.');
    end
    s = aug(i, i+1:n) * x(i+1:n);
    x(i) = (aug(i, n+1) - s) / aug(i, i);
end

end
