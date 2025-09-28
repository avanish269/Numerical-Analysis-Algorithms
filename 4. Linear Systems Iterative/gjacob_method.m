function x = gjacob_method(a, b)
% Solves a system of linear equations using the Gauss-Jacobi iterative method.
%
% x = gjacob_method(a, b) solves the system of linear equations a*x = b
% where a is an n-by-n matrix and b is an n-by-1 column vector.

[m, n] = size(a);
if m ~= n
    error('Matrix "a" must be square.');
end

% Check for diagonal zeros, which would lead to division by zero
if any(diag(a) == 0)
    error('Diagonal elements cannot be zero for the Gauss-Jacobi method.');
end

% Set parameters for the iterative method
tol = 1e-8;
max_iter = 1000;

% Initialize the solution vector
x = zeros(n, 1);
iter = 0;

while iter < max_iter
    x_old = x;
    for i = 1:n
        % Calculate the sum of off-diagonal elements
        sigma = a(i, :) * x_old - a(i, i) * x_old(i);

        % Update the i-th component of the solution vector
        x(i) = (b(i) - sigma) / a(i, i);
    end

    % Check for convergence using the infinity norm
    if norm(x - x_old, inf) < tol
        return;
    end

    iter = iter + 1;
end

warning('Gauss-Jacobi method did not converge within %d iterations.', max_iter);

end
