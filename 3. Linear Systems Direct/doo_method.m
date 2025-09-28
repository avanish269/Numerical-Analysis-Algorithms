function x = doo_method(a, b)
% Solves a system of linear equations using Doolittle's LU decomposition.
%
% x = doo_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

% Doolittle's LU decomposition
L = zeros(n);
U = zeros(n);

for i = 1:n
    % Upper Triangular
    for k = i:n
        sum_val = 0;
        for j = 1:i-1
            sum_val = sum_val + L(i, j) * U(j, k);
        end
        U(i, k) = a(i, k) - sum_val;
    end

    % Lower Triangular
    L(i, i) = 1; % Diagonal of L is 1
    for k = i+1:n
        if U(i, i) == 0
            error('Doolittle decomposition is not possible without pivoting.');
        end
        sum_val = 0;
        for j = 1:i-1
            sum_val = sum_val + L(k, j) * U(j, i);
        end
        L(k, i) = (a(k, i) - sum_val) / U(i, i);
    end
end

% Forward substitution to solve Ly = b
y = zeros(n, 1);
for i = 1:n
    sum_val = 0;
    for j = 1:i-1
        sum_val = sum_val + L(i, j) * y(j);
    end
    y(i) = b(i) - sum_val; % Since L(i,i) is 1
end

% Backward substitution to solve Ux = y
x = zeros(n, 1);
for i = n:-1:1
    if U(i, i) == 0
        error('Matrix is singular.');
    end
    sum_val = 0;
    for j = i+1:n
        sum_val = sum_val + U(i, j) * x(j);
    end
    x(i) = (y(i) - sum_val) / U(i, i);
end

end
