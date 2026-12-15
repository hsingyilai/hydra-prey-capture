function [q,w] = NeuralTentacle(q0,w0,rf0,vf0)
alpha=zeros(19,1);                      %define angular acceleration
load('NeuralNetworkVaribles');             %load the varibles of neural network
a0=zeros(42,1);         %define vectors of each layer of neural network
a1=zeros(38,1);
a2=zeros(38,1);
a3=zeros(19,1);
b1=bias1;          %define biases of each weight
b2=bias2;
b3=bias3;
w01=W01;      %define each weight
w12=W12;
w23=W23;
z1=zeros(38,1);           %define each activation
z2=zeros(38,1);
z3=zeros(19,1);
rho=sqrt(rf0(1)^2+rf0(2)^2);
if rf0(1)>0
    phi = atan(rf0(2)/rf0(1));
else
    if rf0(1)==0
        phi = pi/2*rf0(2)/abs(rf0(2));
    else
        phi = atan(rf0(2)/rf0(1))+pi;
    end
end
if phi>pi
    phi=phi-2*pi;
end
rhodot=(rf0(1)*vf0(1)+rf0(2)*vf0(2))/sqrt(rf0(1)^2+rf0(2))^2;
phidot=1/rho*(vf0(2)*cos(phi)-vf0(1)*sin(phi));
a0(1)=rho;                            %input parameters to neural network
a0(2)=phi;
a0(3)=rhodot;
a0(4)=phidot;
for i=5:23
    a0(i)=q0(i-4);
end
for i=24:42
    a0(i)=w0(i-23);
end
z1=w01*a0+b1;
a1=1+tanh(z1);
z2=w12*a1+b2;
a2=1+tanh(z2);
z3=w23*a2+b3;
a3=500.*(tanh(z3-5)+tanh(z3+5));
alpha=a3;                              %calculate net step of tentacle
q=q0+w0*0.0001+0.5*alpha*0.0001^2;
w=w0+alpha*0.0001;
end

