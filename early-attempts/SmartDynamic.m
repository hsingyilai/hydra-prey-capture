function [frame,sample] = SmartDynamic(x0,y0)          %number of tentacle cell, initial position of food
q0=zeros(19,1);                                 %define angles and position of tentacle
w0=zeros(19,1);
rf0=[x0 y0];                                %initialize food
vf0=zeros(1,2);
p=0:pi/50:2*pi;                                 %angle used to draw mouth
j=1;
for i=1:10000
    rho=sqrt(rf0(1)^2+rf0(2)^2);
    if rho<2
        break
    end
    [q,w,alphaout]=SmartTentacle(q0,w0,rf0);
    r=TentaclePosition(q,19);                       %calculate each cell's position
    [rf,vf] = FoodAcceleration(r,19,rf0,vf0);
    if i>j*100
        plot(r(:,1),r(:,2),"-o",2*cos(p),2*sin(p),rf(1),rf(2),"ok");        %plot tentacle, food and mouth
        axis([-20,20,-20,20]);
        pbaspect([1 1 1]);
        frame(j)=getframe;
        sample(j,1)=rho;              %input rho
        if rf0(1)>0                                  %input phi
            sample(j,2) = atan(rf0(2)/rf0(1));
        else
            if rf0(1)==0
                sample(j,2) = pi/2*rf0(2)/abs(rf0(2));
            else
                sample(j,2)= atan(rf0(2)/rf0(1))+pi;
            end
        end
        if sample(j,2)>pi
            sample(j,2)=sample(j,2)-2*pi;
        end
        sample(j,3)=(rf0(1)*vf0(1)+rf0(2)*vf0(2))/sqrt(rf0(1)^2+rf0(2)^2);           %input radial velocity of food
        sample(j,4)=1/sample(j,1)*(vf0(2)*cos(sample(j,2))-vf0(1)*sin(sample(j,2)));         %input angular velocity of food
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
    rf0=rf;
    vf0=vf;
    q0=q;
    w0=w;
end
end


