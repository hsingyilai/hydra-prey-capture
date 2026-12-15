%Demo of the rule-based controller that the neural network learns from
x0=0;                                           %initial position of food
y0=15;
[frame,sample]=SemiDynamic(x0,y0);
movie(frame, 1);
