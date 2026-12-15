load('SmartSample.mat');         %load samples for training
load('NeuralNetworkVaribles');        %load last time's result
w010=W01;                                           %save orignial value for further plotting
w120=W12;
w230=W23;
b10=bias1;
b20=bias2;
b30=bias3;
z1=zeros(38,28476);                        %build component of neural circuit
z2=zeros(38,28476);
z3=zeros(19,28476);
a0=zeros(42,28476);
a1=zeros(38,28476);
a2=zeros(38,28476);
a3=zeros(19,28476);
y3=zeros(19,28476);                        %define variables used in training
y2=zeros(38,28476);
y1=zeros(38,28476);
Cb3j=zeros(19,28476);
Cb2j=zeros(38,28476);
Cb1j=zeros(38,28476);
Cw23j=zeros(19,38,28476);
Cw12j=zeros(38,38,28476);
Cw01j=zeros(38,42,28476);
Ca2jm=zeros(38,19,28476);
Ca1jl=zeros(38,38,28476);
Ca2j=zeros(38,28476);
Ca1j=zeros(38,28476);
Cb3=zeros(19,1);
Cb2=zeros(38,1);
Cb1=zeros(38,1);
Cw23=zeros(19,38);
Cw12=zeros(38,38);
Cw01=zeros(38,42);
da=0.001;
db=0;
dw=0.001;
for s=1:500                            %repeat training
    b3=bias3;
    b2=bias2;
    b1=bias1;
    w23=W23;
    w12=W12;
    w01=W01;
    for j=1:28476                              %repeat for all samples
        for i=1:42                         %put in input parameters
            a0(i,j)=SmartSample(i,j);
        end
        z1(:,j)=w01*a0(:,j);
        a1(:,j)=1+tanh(z1(:,j));
        z2(:,j)=w12*a1(:,j);
        a2(:,j)=1+tanh(z2(:,j));
        z3(:,j)=w23*a2(:,j);
        a3(:,j)=500.*(tanh(z3(:,j)-5)+tanh(z3(:,j)+5));
        %third layer
        for i=1:19                         %put in input parameters
            y3(i,j)=SmartSample(i+42,j);
        end
        Cb3j(:,j)=500.*(sech(z3(:,j)-5).^2 + sech(z3(:,j) + 5).^2).*2.*(a3(:,j)-y3(:,j));           %Calculate gradient components of third layer
        for l=1:38
            for m=1:19
                Cw23j(m,l,j)=a2(l,j)*500*(sech(z3(m,j)-5)^2+sech(z3(m,j)+5)^2)*2*(a3(m,j)-y3(m,j));
            end
        end
        for m=1:19
            for l=1:38
                Ca2jm(l,m,j)=w23(m,l)*500*(sech(z3(m,j)-5)^2+sech(z3(m,j)+5)^2)*2*(a3(m,j)-y3(m,j));
            end
        end
        Ca2j(:,j)=0;
        for m=1:19
            Ca2j(:,j)=Ca2j(:,j)+Ca2jm(:,m,j)./19;
        end
        %second layer
        y2(:,j)=a2(:,j)-Ca2j(:,j)*da;
        Cb2j(:,j)= sech(z2(:,j)).^2.*2.*(a2(:,j)-y2(:,j));           %Calculate gradient components of third layer
        for k=1:38
            for l=1:38
                Cw12j(l,k,j)=a1(k,j)*sech(z2(l,j))^2*2*(a2(l,j)-y2(l,j));
            end
        end
        for l=1:38
            for k=1:38
                Ca1jl(k,l,j)=w12(l,k)*sech(z2(l,j))^2*2*(a2(l,j)-y2(l,j));
            end
        end
        Ca1j(:,j)=0;
        for l=1:38
            Ca1j(:,j)=Ca1j(:,j)+Ca1jl(:,l,j)./38;
        end
        %first layer
        y1(:,j)=a1(:,j)-Ca1j(:,j)*da;
        Cb1j(:,j)=sech(z1(:,j)).^2.*2.*(a1(:,j)-y1(:,j));           %Calculate gradient components of third layer
        for i=1:42
            for k=1:38
                Cw01j(k,i,j)=a0(i,j)*sech(z1(k,j))^2*2*(a1(k,j)-y1(k,j));
            end
        end
    end
    Cb3(:)=0;                                             %sum up Cb3j
    for j=1:28476
        Cb3=Cb3+Cb3j(:,j)./28476;
    end
    Cb2(:)=0;                                             %sum up Cb2j
    for j=1:28476
        Cb2=Cb2+Cb2j(:,j)./28476;
    end
    Cb1(:)=0;                                             %sum up Cb1j
    for j=1:28476
        Cb1=Cb1+Cb1j(:,j)./28476;
    end
    Cw23(:,:)=0;                                             %sum up Cw23j
    for j=1:28476
        Cw23=Cw23+Cw23j(:,:,j)./28476;
    end
    Cw12(:,:)=0;                                             %sum up Cw12j
    for j=1:28476
        Cw12=Cw12+Cw12j(:,:,j)./28476;
    end
    Cw01(:,:)=0;                                             %sum up Cw01j
    for j=1:28476
        Cw01=Cw01+Cw01j(:,:,j)./28476;
    end
    W01=w01-Cw01.*dw;                                    %Calculate new value of neural network components
    W12=w12-Cw12.*dw;
    W23=w23-Cw23.*dw;
    bias1=b1-Cb1.*db;
    bias2=b2-Cb2.*db;
    bias3=b3-Cb3.*db;
end
save('NeuralNetworkVaribles','W01','W12','W23','bias1','bias2','bias3');          %save result
subplot(3,3,1);
contourf(w010);
subplot(3,3,2);
contourf(w120);
subplot(3,3,3);
contourf(w230);
subplot(3,3,4);
contourf(W01);
subplot(3,3,5);
contourf(W12);
subplot(3,3,6);
contourf(W23);
subplot(3,3,7);
plotb1=[b10';bias1'];
plot(plotb1');
subplot(3,3,8);
plotb2=[b20';bias2'];
plot(plotb2');
subplot(3,3,9);
plotb3=[b30';bias3'];
plot(plotb3');
clear;



