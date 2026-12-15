function [rf,vf] = FoodAcceleration(r,N,rf0,vf0)
af=zeros(1,2);                           %define varibles
lambda=100;
rm=1.3;
beta=1;
for i = 1:N+1                                         %calculate Lennard Jones potential's force
d=sqrt((r(i,1)-rf0(1))^2+(r(i,2)-rf0(2))^2);
af(1)=af(1)+lambda/rm*((rm/d)^13-(rm/d)^7)*(rf0(1)-r(i,1))/d;
af(2)=af(2)+lambda/rm*((rm/d)^13-(rm/d)^7)*(rf0(2)-r(i,2))/d;
end
af=af-beta*sqrt(vf0(1)^2+vf0(2)^2)*vf0;                   %add dragging
rf=rf0+vf0*0.0001+0.5*af*0.0001^2;                        %next instant
vf=vf0+af*0.0001;
end

