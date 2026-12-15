function [frame] = NeuralDynamic(x0,y0)
q0=zeros(19,1);                                 %define angles and position of tentacle
w0=zeros(19,1);
rf0=[x0 y0];                                %initialize food
vf0=zeros(1,2);
p=0:pi/50:2*pi;                                 %angle used to draw mouth
j=1;
for i=1:1000
    rho=sqrt(rf0(1)^2+rf0(2)^2);
    if rho<2
        break;
    end
    [q,w]=NeuralTentacle(q0,w0,rf0,vf0);
    r=TentaclePosition(q,19);                       %calculate each cell's position
    [rf,vf] = NeuralFood(r,rf0,vf0);
    rf0=rf;
    vf0=vf;
    q0=q;
    w0=w;
    if i>j*10
        plot(r(:,1),r(:,2),"-o",2*cos(p),2*sin(p),rf(1),rf(2),"ok");        %plot tentacle, food and mouth
        axis([-20,20,-20,20]);
        pbaspect([1 1 1]);
        frame(j)=getframe;
        j=j+1;
    end
end
end

