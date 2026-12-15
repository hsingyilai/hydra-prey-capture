%Train the network made by ResetSemiNetwork.m.  Run again to continue the training.
%The result goes to SemiNetworkRetrained.mat, so the original SemiNetwork.mat is not changed
iterations=10000;                               %times to go through all samples
load('SemiSample.mat');         %load samples for training
load('SemiNetworkRetrained');        %load last time's result
w010=W01;                                           %save orignial value for further plotting
w120=W12;
w230=W23;
b10=bias1;
b20=bias2;
b30=bias3;
z1=zeros(12,74);                        %build component of neural circuit
z2=zeros(8,74);
z3=zeros(4,74);
a0=zeros(21,74);
a1=zeros(12,74);
a2=zeros(8,74);
a3=zeros(4,74);
y3=zeros(4,74);                        %define variables used in training
y2=zeros(8,74);
y1=zeros(12,74);
Cb3j=zeros(4,74);
Cb2j=zeros(8,74);
Cb1j=zeros(12,74);
Cw23j=zeros(4,8,74);
Cw12j=zeros(8,12,74);
Cw01j=zeros(12,21,74);
Ca2jm=zeros(8,4,74);
Ca1jl=zeros(12,8,74);
Ca2j=zeros(8,74);
Ca1j=zeros(12,74);
Cb3=zeros(4,1);
Cb2=zeros(8,1);
Cb1=zeros(12,1);
Cw23=zeros(4,8);
Cw12=zeros(8,12);
Cw01=zeros(12,21);
da=1;
db=1;
dw=1;
for s=1:iterations                           %repeat training
    b3=bias3;
    b2=bias2;
    b1=bias1;
    w23=W23;
    w12=W12;
    w01=W01;
    for j=1:74                              %repeat for all samples
        for i=1:21                         %put in input parameters
            a0(i,j)=SemiSample(i,j);
        end
        z1(:,j)=w01*a0(:,j)+b1;
        a1(:,j)=0.5+tanh(z1(:,j))./2;
        z2(:,j)=w12*a1(:,j)+b2;
        a2(:,j)=0.5+tanh(z2(:,j))./2;
        z3(:,j)=w23*a2(:,j)+b3;
        a3(:,j)=0.5+tanh(z3(:,j))./2;
        %third layer
        for i=1:4                         %put in input parameters
            y3(i,j)=SemiSample(i+21,j);
        end
        Cb3j(:,j)=sech(z3(:,j)).^2.*(a3(:,j)-y3(:,j));           %Calculate gradient components of third layer
        for l=1:8
            for m=1:4
                Cw23j(m,l,j)=a2(l,j)*sech(z3(m,j))^2*(a3(m,j)-y3(m,j));
            end
        end
        for m=1:4
            for l=1:8
                Ca2jm(l,m,j)=w23(m,l)*sech(z3(m,j))^2*(a3(m,j)-y3(m,j));
            end
        end
        Ca2j(:,j)=0;
        for m=1:4
            Ca2j(:,j)=Ca2j(:,j)+Ca2jm(:,m,j)./4;
        end
        %second layer
        y2(:,j)=a2(:,j)-Ca2j(:,j)*da;
        Cb2j(:,j)= sech(z2(:,j)).^2.*(a2(:,j)-y2(:,j));           %Calculate gradient components of third layer
        for k=1:12
            for l=1:8
                Cw12j(l,k,j)=a1(k,j)*sech(z2(l,j))^2*(a2(l,j)-y2(l,j));
            end
        end
        for l=1:8
            for k=1:12
                Ca1jl(k,l,j)=w12(l,k)*sech(z2(l,j))^2*(a2(l,j)-y2(l,j));
            end
        end
        Ca1j(:,j)=0;
        for l=1:8
            Ca1j(:,j)=Ca1j(:,j)+Ca1jl(:,l,j)./8;
        end
        %first layer
        y1(:,j)=a1(:,j)-Ca1j(:,j)*da;
        Cb1j(:,j)=sech(z1(:,j)).^2.*(a1(:,j)-y1(:,j));           %Calculate gradient components of third layer
        for i=1:21
            for k=1:12
                Cw01j(k,i,j)=a0(i,j)*sech(z1(k,j))^2*(a1(k,j)-y1(k,j));
            end
        end
    end
    Cb3(:)=0;                                             %sum up Cb3j
    for j=1:74
        Cb3=Cb3+Cb3j(:,j)./74;
    end
    Cb2(:)=0;                                             %sum up Cb2j
    for j=1:74
        Cb2=Cb2+Cb2j(:,j)./74;
    end
    Cb1(:)=0;                                             %sum up Cb1j
    for j=1:74
        Cb1=Cb1+Cb1j(:,j)./74;
    end
    Cw23(:,:)=0;                                             %sum up Cw23j
    for j=1:74
        Cw23=Cw23+Cw23j(:,:,j)./74;
    end
    Cw12(:,:)=0;                                             %sum up Cw12j
    for j=1:74
        Cw12=Cw12+Cw12j(:,:,j)./74;
    end
    Cw01(:,:)=0;                                             %sum up Cw01j
    for j=1:74
        Cw01=Cw01+Cw01j(:,:,j)./74;
    end
    W01=w01-Cw01.*dw;                                    %Calculate new value of neural network components
    W12=w12-Cw12.*dw;
    W23=w23-Cw23.*dw;
    bias1=b1-Cb1.*db;
    bias2=b2-Cb2.*db;
    bias3=b3-Cb3.*db;
end
[~,chosen]=max(a3);                                  %compare chosen actions with the labels
[~,wanted]=max(y3);
fprintf('Samples classified correctly: %d of 74\n',sum(chosen==wanted));
save('SemiNetworkRetrained','W01','W12','W23','bias1','bias2','bias3');          %save result
plotw01=(W01-w010)./w010;
subplot(3,3,1);
contourf(plotw01);
plotw12=(W12-w120)./w120;
subplot(3,3,2);
contourf(plotw12);
plotw23=(W23-w230)./w230;
subplot(3,3,3);
contourf(plotw23);
subplot(3,3,4);
contourf(W01);
subplot(3,3,5);
contourf(W12);
subplot(3,3,6);
contourf(W23);
plotb1=(bias1-b10)./b10;
subplot(3,3,7);
plot(plotb1);
plotb2=(bias2-b20)./b20;
subplot(3,3,8);
plot(plotb2);
plotb3=(bias3-b30)./b30;
subplot(3,3,9);
plot(plotb3);
clear;
