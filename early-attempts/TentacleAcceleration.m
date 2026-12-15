function [q,w,alphaout] = TentacleAcceleration(q0,w0,N,rf0,vf0)
alpha=zeros(N,1);                      %define angular acceleration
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
if phi<pi/2           %calculate next step of cell's motion
    for i=1:4
        alpha(i)=1000/exp(i^2)-50*w0(i);
    end
    for i=5:N
        alpha(i)=0.5*(i-5)^1.4;
    end
else
    if phi<pi/2*1.01
        for i=1:N
            alpha(i)=-30*i*abs(w0(i))*w0(i);
        end
    else
        alpha(1)=-470-50*w0(1);
        for i=2:8
            alpha(i)=570*((i-1)/9)-150*w0(i);
        end
        for i=9:N
            alpha(i)=-30*i*abs(w0(i))*w0(i);
        end
    end
end
alphaout=alpha;                           %output angular acceleration of tentacle
q=q0+w0*0.0001+0.5*alpha*0.0001^2;
w=w0+alpha*0.0001;
end

