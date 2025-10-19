function [Theta] = gradient_descent(FeatureMatrix, Y, n, m, alpha, iter)
    % FeatureMatrix -> the matrix with all training examples
    % Y -> the vector with all actual values
    % n -> the number of predictors
    % m -> the number of trainings
    % alpha -> the learning rate
    % iter -> the number of iterations

    % Theta -> the vector of weights

    % TODO: gradient_descent implementation
    Theta = zeros(n, 1);

    for step = 1:iter
        predictions = FeatureMatrix * Theta;
        errors = predictions - Y;
        gradient = (1 / m) * (FeatureMatrix' * errors);
        Theta = Theta - alpha * gradient;
    endfor

    % Punem pe prima pozitie 0
    aux = zeros(n + 1, 1);
    aux(2:n + 1) = Theta;
    Theta = zeros(n + 1, 1);
    Theta(1) = 0;
    Theta(2:n + 1) = aux(2:n + 1);
end
