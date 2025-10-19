function [Theta] = normal_equation(FeaturesMatrix, Y, tol, iter)
    % Calculam A = X'X si verificam daca este pozitiv definit
    A = FeaturesMatrix' * FeaturesMatrix;
    [~, p] = chol(A);
    [n, m] = size(FeaturesMatrix);
    % Daca A nu este pozitiv definit, returnam Theta ca vector de zerouri
    if p > 0
        Theta = zeros(m, 1);
        return;
    end

    % Calculam b = X'Y
    b = FeaturesMatrix' * Y;
    Theta = zeros(m, 1);
    r = b - A * Theta;
    v = r;
    k = 1;
    % Iteratii pentru metoda gradientului conjugat
    while k <= iter && r' * r > tol^2
        % Verificam convergenta

        t_k = (r' * r) / (v' * (A * v));

        Theta = Theta + t_k * v;
        r_new = r - t_k * (A * v);

        s_k = (r_new' * r_new) / (r' * r);

        v = r_new + s_k * v;
        r = r_new;
        k = k + 1;
    end

    % Punem pe prima pozitie 0
    aux = zeros(m + 1, 1);
    aux(2:m + 1) = Theta;
    Theta = zeros(m + 1, 1);
    Theta(1) = 0;
    Theta(2:m + 1) = aux(2:m + 1);
end
