function [r] = TentaclePosition(q,N)
r=zeros(N+1,2);                                
rn=zeros(N,2);                                 %define displacement between each cell of tentacle
dr=zeros(N,2);
dr(1,1)=cos(q(1));                             %initialize displacement between each tentacle cell
dr(1,2)=sin(q(1));
rn(1,1)=-sin(q(1));
rn(1,2)=cos(q(1));         
for i=2:N                                           %calculate displacement between each tentacle cell
    dr(i,1)=cos(q(i))*dr(i-1,1)+sin(q(i))*rn(i-1,1);
    dr(i,2)=cos(q(i))*dr(i-1,2)+sin(q(i))*rn(i-1,2);
    rn(i,1)=-dr(i,2);
    rn(i,2)=dr(i,1);
end
for l=2:N+1                                   %calculate position of each tentacle cell
    r(l,1)=r(l-1,1)+dr(l-1,1);
    r(l,2)=r(l-1,2)+dr(l-1,2);
end
end

