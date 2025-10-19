function [FeatureMatrix] = prepare_for_regression(InitialMatrix)
    % InitialMatrix -> the matrix that must be transformed

    % FeatureMatrix -> the matrix with all training examples

    % TODO: prepare_for_regression implementation
    [m, n] = size(InitialMatrix);

    FeatureMatrix = zeros(m, 0);

    for i = 1:m
        contor = 0; % Index curent în FeatureMatrix

        for j = 1:n
            element = InitialMatrix{i, j};

            % Procesare coloană numerică sau yes/no
            if ischar(element) == 0 || strcmp(element, 'yes') || strcmp(element, 'no')

                if ischar(element)

                    if strcmp(element, 'yes')
                        FeatureMatrix(i, contor + 1) = 1;
                    else
                        FeatureMatrix(i, contor + 1) = 0;
                    end

                else
                    FeatureMatrix(i, contor + 1) = element;
                end

                contor = contor + 1;

                % Procesare string
            else

                if strcmp(element, 'semi-furnished')
                    FeatureMatrix(i, contor + 1) = 1;
                    FeatureMatrix(i, contor + 2) = 0;
                elseif strcmp(element, 'unfurnished')
                    FeatureMatrix(i, contor + 1) = 0;
                    FeatureMatrix(i, contor + 2) = 1;
                elseif strcmp(element, 'furnished')
                    FeatureMatrix(i, contor + 1) = 0;
                    FeatureMatrix(i, contor + 2) = 0;
                end

                contor = contor + 2;
            end

        end

    end

end
