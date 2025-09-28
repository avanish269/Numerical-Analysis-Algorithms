function x = chol_method(a, b)
% Solves a system of linear equations using Cholesky's LU decomposition.
%
% x = chol_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n symmetric positive-definite matrix and b is an
% n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end
if ~isequal(a, a')
    error('Matrix "a" must be symmetric.');
end

% Cholesky decomposition (A = L*L')
L = zeros(n);
for i = 1:n
    for j = 1:i
        sum_val = 0;
        if j < i
            for k = 1:j-1
                sum_val = sum_val + L(i, k) * L(j, k);
            end
            L(i, j) = (a(i, j) - sum_val) / L(j, j);
        else % j == i
            for k = 1:j-1
                sum_val = sum_val + L(j, k)^2;
            end
            val = a(j, j) - sum_val;
            if val <= 0
                error('Matrix must be positive definite.');
            end
            L(j, j) = sqrt(val);
        end
    end
end

% Forward substitution to solve Ly = b
y = zeros(n, 1);
for i = 1:n
    sum_val = 0;
    for j = 1:i-1
        sum_val = sum_val + L(i, j) * y(j);
    end
    y(i) = (b(i) - sum_val) / L(i, i);
end

% Backward substitution to solve L'x = y
x = zeros(n, 1);
LT = L'; % Transpose of L
for i = n:-1:1
    sum_val = 0;
    for j = i+1:n
        sum_val = sum_val + LT(i, j) * x(j);
    end
    x(i) = (y(i) - sum_val) / LT(i, i);
end

end
