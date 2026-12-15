%Make a new network with random weights and biases, as a starting point for SemiTraining.m
W01=rand(12,21)-0.5;
W12=rand(8,12)-0.5;
W23=rand(4,8)-0.5;
bias1=rand(12,1)-0.5;
bias2=rand(8,1)-0.5;
bias3=rand(4,1)-0.5;
save('SemiNetworkRetrained','W01','W12','W23','bias1','bias2','bias3');
clear;
