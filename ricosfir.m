function [htt] = ricosfir(N,fs,Tb,a)
RB=1/Tb;
fn=RB/2;
n = 0:N;
fd = (1-a)*fn;
fu = (1+a)*fn;
fk = n.*fs/N;

for i=1:N
    if(fk(i)<=fd)
             H(i) = 1;H(N+2-i)= H(i);
    elseif(fk(i)<=fu)                
              H(i)=sqrt(0.5*(1+cos(pi*Tb/alpha*(fk-(1-alpha)/(2*Tb)))));H(N+2-i)= H(i);  
    else
        H(i) = 0;H(N+2-i) = H(i);  
    end
end

ht = ifft(H);
for i = 1:N/2 %线性相位
   htt(i) =  ht(i+N/2+1);
   htt(N/2+i+1) = ht(i+1);
end
htt(N/2+1) = ht(1);

end