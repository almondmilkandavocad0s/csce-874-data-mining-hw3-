function idx = findClosesCentroid(X, centroids)

K = size(centroids,1);
idx = zeros(size(X,1), 1);

for i = 1:size(X,1)
    point = X(i, :);
    firstCentroid = centroids(1,:);
    %point_array = table2array(point);
    %first_centroid = table2array(firstCentroid);
    minDistance = sum((point-firstCentroid).^2);
    idx(i) = 1;
    
    for j = 2:K 
    centroid = centroids(j,:);
    %centroid_array = table2array(centroid);
    tempDistance = sum((point-centroid).^2);
        if tempDistance < minDistance
          minDistance = tempDistance;
          idx(i) = j;
        end
    end
end
end
