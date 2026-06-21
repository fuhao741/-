function [BIT,N] = ADD_ZERO(BIT,Rb)

N=length(BIT);
if(rem(length(BIT)/Rb,1)~=0)
    NUM=floor(1+length(BIT)/Rb);
    ADD=zeros(1,NUM*Rb-length(BIT))';
    BIT=[BIT;ADD];
    N=length(BIT);
end

end