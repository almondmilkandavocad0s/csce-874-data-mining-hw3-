function centroids = initCentroids(X, K)

%%
centroids = zeros(K, size(X,2));
%%
[m n] = size(X);
randomIndices = randperm(m, K);
centroids = X(randomIndices, :);

end