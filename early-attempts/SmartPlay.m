addpath(fullfile(fileparts(mfilename('fullpath')),'..','src'));          %shared functions are in src
SmartSample2=[];                                %start from an empty list of samples
save('SmartSample2','SmartSample2');
y0=5;
for j=1:8
    x0=-12;
    for i=1:25
        load('SmartSample2');
        [frame,sample]=SmartDynamic(x0,y0);
        %movie(frame, 1);
        SmartSample2=[SmartSample2;sample];
        save('SmartSample2','SmartSample2');
        x0=x0+1;
        clear frame sample SmartSample2;
    end
    y0=y0+1;
end
y0=-5;
for j=1:8
    x0=-12;
    for i=1:25
        load('SmartSample2');
        [frame,sample]=SmartDynamic(x0,y0);
        %movie(frame, 1);
        SmartSample2=[SmartSample2;sample];
        save('SmartSample2','SmartSample2');
        x0=x0+1;
        clear frame sample SmartSample2;
    end
    y0=y0-1;
end

%SmartSample.mat holds the transpose of SmartSample2 (each column is one sample)
