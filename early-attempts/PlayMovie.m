addpath(fullfile(fileparts(mfilename('fullpath')),'..','src'));          %shared functions are in src
clear frame;
[frame]=NeuralDynamic(2,10);
movie(frame,1);
