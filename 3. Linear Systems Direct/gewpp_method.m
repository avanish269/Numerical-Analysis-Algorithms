function x = gewpp_method(a, b)
% Solves a system of linear equations using Gaussian elimination with partial pivoting.
%
% x = gewpp_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

% Create augmented matrix and pivoting vector
aug = [a, b];
p = (1:n)';

% Forward elimination with partial pivoting
for k = 1:n-1
    % Find pivot row
    [~, max_row_idx] = max(abs(aug(p(k:n), k)));
    max_row_idx = max_row_idx + k - 1;

    % Swap rows in pivot vector
    if max_row_idx ~= k
        temp = p(k);
        p(k) = p(max_row_idx);
        p(max_row_idx) = temp;
    end

    % Check for singularity
    if aug(p(k), k) == 0
        error('Matrix is singular.');
    end

    % Elimination
    for i = k+1:n
        m = aug(p(i), k) / aug(p(k), k);
        aug(p(i), :) = aug(p(i), :) - m * aug(p(k), :);
    end
end

% Back substitution
x = zeros(n, 1);
for i = n:-1:1
    s = aug(p(i), i+1:n) * x(i+1:n);
    x(i) = (aug(p(i), n+1) - s) / aug(p(i), i);
end

end
