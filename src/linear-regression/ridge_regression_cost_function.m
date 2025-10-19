function [Error] = ridge_regression_cost_function(Theta, Y, FeatureMatrix, lambda)
    % Theta -> the vector of weights
    % Y -> the vector with all actual values
    % FeatureMatrix -> the matrix with all training examples
    % lambda -> regularization parameter that controls the amount of
    %           shrinkage applied to the regression coefficients

    % Error -> the error of the regularized cost function

    % TODO: ridge_regression_cost_function implementation
    m = length(Y);
    % Sarim peste primul element din Theta
    predictions = FeatureMatrix * Theta(2:end);

    squared_errors = (predictions - Y).^2;

    sum_1 = (1 / (2 * m)) * sum(squared_errors);

    sum_2 = lambda * sum(Theta.^2);

    Error = sum_1 + sum_2;
end
