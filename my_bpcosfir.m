function [htt] = my_bpcosfir(fs,fc,RB,N,a,TYPE)
fn=RB/2;
fn=fn;
n = 0:N;
fd = (1-a)*fn;
fu = (1+a)*fn;
fk = n.*fs/N;

for i =1:N/2 % 设计带通滤波器频率响应
    if (fk(i)<(fd))
      H(i) = 1;H(N+2-i) = H(i);  
    elseif (fk(i)<(fu))
      H(i) = sqrt(0.5*(cos(pi*(fk(i)-(fd))/(fu-fd))+1));H(N+2-i) = H(i);  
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

t=0:1:N;    
if fc~=0&&contains(TYPE,'COS')
    htt=htt.*cos(2*pi*fc*t/fs);  
end
if fc~=0&&contains(TYPE,'SIN')
    htt=htt.*cos(2*pi*fc*t/fs);  
end

% figure(1);
% plot(n,htt);
% xlabel('t'),ylabel('h(t)'),title('t-H(t)');

HH = fft(htt);
% figure
% plot(fk(1:N/2),abs(HH(1:N/2)));
% xlabel('f/Hz'),ylabel('H(f)'),title('f-H(f)');
% figure
% plot(fk(1:N/2),20*log10(abs(HH(1:N/2))));
% xlabel('f/Hz'),ylabel('20*log10(H(f))/dB'),title('f-H(f)');
end