function [centroids, idx] = kmeans(X, initial_centroids, max_iterations)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here
% Initialize values
[m n] = size(X);
K = size(initial_centroids, 1);
centroids = initial_centroids;
previous_centroids = centroids;
idx = zeros(m, 1);

% Run K-Means
for i=1:max_iterations
    
    % Output progress
    fprintf('K-Means iteration %d/%d...\n', i, max_iterations);
    % Based on initial centroids, calculate SSD and assign points to the
    % cluster for each value in X
    idx = findClosestCentroid(X, centroids);    
    % Calculate new centroids
    centroids = calcCentroid(idx, X, K)   
end

end

