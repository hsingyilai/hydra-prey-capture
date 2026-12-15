%Rebuild the training samples: run the rule-based controller once
%and merge its 7 outputs into the 4 actions that the neural network chooses from
[frame,sample]=SemiDynamic(0,15);
SemiSample=zeros(25,size(sample,1));            %each column is one sample
SemiSample(1:2,:)=sample(:,1:2)';               %input position of food (rho and phi)
SemiSample(3:21,:)=sample(:,5:23)';             %input angles of tentacle
SemiSample(22,:)=(sample(:,43)+sample(:,44))';  %approach (positive or negative direction)
SemiSample(23,:)=(sample(:,45)+sample(:,46))';  %grab (positive or negative direction)
SemiSample(24,:)=(sample(:,47)+sample(:,48))';  %twist (positive or negative direction)
SemiSample(25,:)=sample(:,49)';                 %pull
save('SemiSampleRebuilt','SemiSample');
original=load('SemiSample.mat');                %compare with the samples used in the project
fprintf('Largest difference from SemiSample.mat: %g\n',max(max(abs(SemiSample-original.SemiSample))));
