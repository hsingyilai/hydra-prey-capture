function [q,w,a3] = SemiNeuralTentacle(q0,w0,rf0,network)
alpha=zeros(19,1);                      %define angular acceleration
a0=zeros(21,1);         %define vectors of each layer of neural network
a1=zeros(12,1);
a2=zeros(8,1);
a3=zeros(4,1);
z1=zeros(12,1);           %define each activation
z2=zeros(8,1);
z3=zeros(4,1);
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
a0(1)=rho;
a0(2)=phi;
a0(3:21)=q0(1:19);
z1=network.W01*a0+network.bias1;
a1=0.5+tanh(z1)./2;
z2=network.W12*a1+network.bias2;
a2=0.5+tanh(z2)./2;
z3=network.W23*a2+network.bias3;
a3=0.5+tanh(z3)./2;
[M,I]=max(a3);                               %find the most activated neuron
if I==1
    if rho*(phi-q0(1))>=3                       %approach food in positive direction
        alpha(1)=-400*((q0(1)-phi)+1.5/rho)-40*w0(1);
    else
        if rho*(phi-q0(1))<-3                  %approach food in negative direction
            alpha(1)=-400*((q0(1)-phi)-1.5/rho)-40*w0(1);
        end
    end
    for i=2:19                                          %middle part stay straight
        alpha(i)=-100*q0(i)-20*w0(i);
    end
else
    if I==2
        if rho*(phi-q0(1))>=3                       %approach food in positive direction
            alpha(1)=-400*((q0(1)-phi)+1.5/rho)-40*w0(1);
        else
            if rho*(phi-q0(1))<-3                  %approach food in negative direction
                alpha(1)=-400*((q0(1)-phi)-1.5/rho)-40*w0(1);
            end
        end
        for i=2:14                                          %middle part stay straight
            alpha(i)=-100*q0(i)-20*w0(i);
        end
        if phi>=q0(1)                                       %grab food in positive direction
            alpha(1)=-400*((q0(1)-phi)+1.5/rho)-40*w0(1);
            for i=15:19
                alpha(i)=-400*(q0(i)-pi/5*0.9)-40*w0(i);
            end
        else                                               %grab food in negative direction
            alpha(1)=-400*((q0(1)-phi)-1.5/rho)-40*w0(1);
            for i=15:19
                alpha(i)=-400*(q0(i)+pi/5*0.9)-40*w0(i);
            end
        end
    else
        if I==3
            if phi>=q0(1)                                          %twist in positive direction
                alpha(1)=-400*((q0(1)-phi)+pi)-40*w0(1);
                for i=15:19
                    alpha(i)=-400*(q0(i)-pi/5*0.9)-40*w0(i);
                end
            else                                                 %twist in negative direction
                alpha(1)=-400*((q0(1)-phi)-pi)-40*w0(1);
                for i=15:19
                    alpha(i)=-400*(q0(i)+pi/5*0.9)-40*w0(i);
                end
            end
            for i=2:4
                alpha(i)=-alpha(1)/3*1.05;
            end
            for i=5:14                                          %middle part stay straight
                alpha(i)=-100*q0(i)-20*w0(i);
            end
        else
            if I==4
                if phi>=q0(1)                                          %twist in positive direction
                    alpha(1)=-400*((q0(1)-phi)+pi)-40*w0(1);
                    for i=15:19
                        alpha(i)=-400*(q0(i)-pi/5*0.9)-40*w0(i);
                    end
                else                                                 %twist in negative direction
                    alpha(1)=-400*((q0(1)-phi)-pi)-40*w0(1);
                    for i=15:19
                        alpha(i)=-400*(q0(i)+pi/5*0.9)-40*w0(i);
                    end
                end
                for i=3:14
                    alpha(i)=-1296*(q0(i)-q0(i-1))-72*w0(i);
                end
                alpha(2)=-400*q0(2)-40*w0(2);
            end
        end
    end
end                            
q=q0+w0*0.0001+0.5*alpha*0.0001^2;           %calculate net step of tentacle
w=w0+alpha*0.0001;
end
