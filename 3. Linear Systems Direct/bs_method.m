function x = bs_method(a, b)
% Solves an upper triangular system by back-substitution.
%
% x = bs_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n upper triangular matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

x = zeros(n, 1);
for j = n:-1:1
    if a(j, j) == 0
        error('Matrix is singular.');
    end
    x(j) = b(j) / a(j, j);
    b(1:j-1) = b(1:j-1) - a(1:j-1, j) * x(j);
end

end
