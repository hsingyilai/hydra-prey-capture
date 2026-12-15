addpath(fullfile(fileparts(mfilename('fullpath')),'..','src'));          %shared functions are in src
N=19;                      %number of tentacle cell
clear frame;
[frame,sample]=Dynamic(N);
movie(frame, 1);
sample;
