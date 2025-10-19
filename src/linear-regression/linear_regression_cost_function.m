function [Error] = linear_regression_cost_function(Theta, Y, FeatureMatrix)
    % Theta -> the vector of weights
    % Y -> the vector with all actual values
    % FeatureMatrix -> the matrix with all training examples

    % Error -> the error of the regularized cost function

    % TODO: linear_regression_cost_function implementation
    [m n] = size(FeatureMatrix);
    predictions = FeatureMatrix * Theta(2:end);
    squared_errors = (predictions - Y).^2;
    Error = (1 / (2 * m)) * (sum(squared_errors));
end
