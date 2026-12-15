function [frame,sample] = Dynamic(N)          %number of tentacle cell, initial position of food
sample=zeros(46,61);                              %input(1~42) and output(43~61) parameters of each frame
q0=zeros(N,1);                                 %define angles and position of tentacle
w0=zeros(N,1);
rf0=[0.1 13];                                %initialize food
vf0=zeros(1,2);
p=0:pi/50:2*pi;                                 %angle used to draw mouth
j=1;
for i = 1:4700
    [q,w,alphaout]=TentacleAcceleration(q0,w0,N,rf0,vf0);
    r=TentaclePosition(q,N);                       %calculate each cell's position
    [rf,vf] = FoodAcceleration(r,N,rf0,vf0);
    rf0=rf;
    vf0=vf;
    q0=q;
    w0=w;
    if i>j*100
        plot(r(:,1),r(:,2),"-o",2*cos(p),2*sin(p),rf(1),rf(2),"ok");        %plot tentacle, food and mouth
        axis([-N-1,N+1,-N-1,N+1]);
        pbaspect([1 1 1]);
        frame(j)=getframe;
        sample(j,1)=sqrt(rf(1)^2+rf(2)^2);              %input rho
        if rf(1)>0                                  %input phi
            sample(j,2) = atan(rf(2)/rf(1));
        else
            if rf(1)==0
                sample(j,2) = pi/2*rf(2)/abs(rf(2));
            else
                sample(j,2)= atan(rf(2)/rf(1))+pi;
            end
        end
        sample(j,3)=(rf(1)*vf(1)+rf(2)*vf(2))/sqrt(rf(1)^2+rf(2)^2);           %input radial velocity of food
        sample(j,4)=1/sample(j,1)*(vf(2)*cos(sample(j,2))-vf(1)*sin(sample(j,2)));         %input angular velocity of food
        for k =5:23                                               %input angle of tentacle
            sample(j,k)=q(k-4);
        end
        for k =24:42                                               %input angular velocity of tentacle
            sample(j,k)=w(k-23);
        end
        for k =43:61                                               %input resulting angular acceleration
            sample(j,k)=alphaout(k-42);
        end
        j=j+1;
    end
end
end
