load ('NeuralNetworkVaribles')
bias1(:)=0;
bias2(:)=0;
bias3(:)=0;
W01=rand(38,42)-0.5;
W12=rand(38,38)-0.5;
W23=rand(19,38)-0.5;
save('NeuralNetworkVaribles','bias1','bias2','bias3','W01','W12','W23');
clear;