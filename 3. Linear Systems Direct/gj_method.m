function x = gj_method(a, b)
% Solves a system of linear equations using Gauss-Jordan elimination.
%
% x = gj_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

% Create augmented matrix
aug = [a, b];

% Gauss-Jordan elimination with partial pivoting
for i = 1:n
    % Pivoting
    [~, pivot_row] = max(abs(aug(i:n, i)));
    pivot_row = pivot_row + i - 1;
    if pivot_row ~= i
        aug([i, pivot_row], :) = aug([pivot_row, i], :);
    end

    % Check for singularity
    if aug(i, i) == 0
        error('Matrix is singular.');
    end

    % Normalize the pivot row
    aug(i, :) = aug(i, :) / aug(i, i);

    % Eliminate other entries in the current column
    for j = 1:n
        if i ~= j
            aug(j, :) = aug(j, :) - aug(j, i) * aug(i, :);
        end
    end
end

% Extract the solution
x = aug(:, n+1);

end
