%Main demo: the neural network catches the prey
networkFile='SemiNetwork.mat';                  %change to 'SemiNetworkRetrained.mat' to test your own training
clear frame fig;
[frame]=SemiNeuralDynamic(0,15,networkFile);
fig=figure;
set(gcf,'position',[0 0 1600 1000]);
movie(fig,frame,3);
