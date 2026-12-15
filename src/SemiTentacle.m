function [q,w,phaseout] = SemiTentacle(q0,w0,rf0)
alpha=zeros(19,1);                      %define angular acceleration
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
theta=0;                               %calculate the totalangle of tentacle
for i=2:19
    theta=theta+q0(i);
end
if abs(theta)<pi*0.6                             %calculate each angular acceleration
    if rho*(phi-q0(1))>=3                       %approach food in positive direction
        phaseout=[1 0 0 0 0 0 0 ];
        alpha(1)=-400*((q0(1)-phi)+1.5/rho)-40*w0(1);
    else
        if rho*(phi-q0(1))<-3                  %approach food in negative direction
            phaseout=[0 1 0 0 0 0 0 ];
            alpha(1)=-400*((q0(1)-phi)-1.5/rho)-40*w0(1);
        else
            if phi>=q0(1)                                       %grab food in positive direction
                phaseout=[0 0 1 0 0 0 0 ];
                alpha(1)=-400*((q0(1)-phi)+1.5/rho)-40*w0(1);
                for i=15:19
                    alpha(i)=-400*(q0(i)-pi/5*0.9)-40*w0(i);
                end
            else                                               %grab food in negative direction
                phaseout=[0 0 0 1 0 0 0 ];
                alpha(1)=-400*((q0(1)-phi)-1.5/rho)-40*w0(1);
                for i=15:19
                    alpha(i)=-400*(q0(i)+pi/5*0.9)-40*w0(i);
                end
            end
        end
    end
    for i=2:14                                          %middle part stay straight
        alpha(i)=-100*q0(i)-20*w0(i);
    end
else
    if phi>=q0(1)                                          %twist in positive direction
        phaseout=[0 0 0 0 1 0 0 ];
        alpha(1)=-400*((q0(1)-phi)+pi)-40*w0(1);
        for i=15:19
            alpha(i)=-400*(q0(i)-pi/5*0.9)-40*w0(i);
        end
    else                                                 %twist in negative direction
        phaseout=[0 0 0 0 0 1 0 ];
        alpha(1)=-400*((q0(1)-phi)-pi)-40*w0(1);
        for i=15:19
            alpha(i)=-400*(q0(i)+pi/5*0.9)-40*w0(i);
        end
    end
    if abs(q0(1)-phi)<pi*0.8
        for i=2:4
            alpha(i)=-alpha(1)/3*1.05;
        end
    else                                              %pull back
        phaseout=[0 0 0 0 0 0 1];
        alpha(2)=-400*q0(2)-40*w0(2);
        for i=3:14
            alpha(i)=-1296*(q0(i)-q0(i-1))-72*w0(i);
        end
    end
end
q=q0+w0*0.0001+0.5*alpha*0.0001^2;
w=w0+alpha*0.0001;
end

