function centroids = calcCentroid(idx, X, K)
[m n] = size(X);
centroids = zeros(K, n);

for i=1:K
  X_k = X(idx==i,:);
  % mean of all points with Kth label
  [sizeXk ~] = size(X_k);
  centroids(i,:) = sum(X_k(:,1:end))/sizeXk;  
  
end
end