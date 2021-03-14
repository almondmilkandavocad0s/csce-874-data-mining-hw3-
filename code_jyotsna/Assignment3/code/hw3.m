%%
clear ; close all; clc
%%
%Load Iris data
data = readtable('datasets/iris_2.csv');
%%
%Initialize Params
K = 3;
max_iterations = 10;
X = table2array(data);
% Randomely Generate Initial Centroids
initial_centroids = initCentroids(X,K)

%%
[centroids, idx] = kmeans(X, initial_centroids, max_iterations);
