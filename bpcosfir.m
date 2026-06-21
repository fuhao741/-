function [htt] = bpcosfir(fs,fc,RB,N,a,TYPE)
fn=RB/2;
n = 0:N;
fd = (1-a)*fn;
fu = (1+a)*fn;
fk = n.*fs/N;
if (fc==0)
for i =1:N/2 % 设计带通滤波器频率响应
    if (fk(i)<(fd))
      H(i) = 1;H(N+2-i) = H(i);  
    elseif (fk(i)<(fu))
      H(i) = sqrt(0.5*(cos(pi*(fk(i)-(fd))/(fu-fd))+1));H(N+2-i) = H(i);  
    else 
      H(i) = 0;H(N+2-i) = H(i);  
    end
end
else
    for i =1:N/2 % 设计带通滤波器频率响应
        if (fk(i)<(fc-fu))
         H(i)=0;H(N+2-i) = H(i);  
    elseif (fk(i)<(fc-fd))
        if contains(TYPE,'COS')
        H(i)= sqrt(0.5*(sin(pi*(fk(i)-(fc-fu))/(fu-fd)-0.5*pi)+1));H(N+2-i) = H(i);  
        else
        H(i)= sqrt(0.5*(sin(pi*(fk(i)-(fc-fu))/(fu-fd)-pi)+1));H(N+2-i) = H(i);  
        end 
    elseif (fk(i)<(fc+fd))
        H(i) = 1;H(N+2-i) = H(i);  
    elseif (fk(i)<(fc+fu))
        if contains(TYPE,'COS')
        H(i) = sqrt(0.5*(cos(pi*(fk(i)-(fc+fd))/(fu-fd))+1));H(N+2-i) = H(i);  
        else
        H(i) = sqrt(0.5*(cos(pi*(fk(i)-(fc+fd))/(fu-fd)-0.5*pi)+1));H(N+2-i) = H(i);      
        end
    else 
            H(i) = 0;H(N+2-i) = H(i);  
        end
    end
end

ht = ifft(H);
for i = 1:N/2 %线性相位
   htt(i) =  ht(i+N/2);
   htt(N/2+i) = ht(i);
end
htt(N/2+1) = ht(1);

% figure(1);
% plot(n,htt);
% xlabel('t'),ylabel('h(t)'),title('t-H(t)');

HH = fft(htt);
figure
plot(fk(1:N/2),abs(HH(1:N/2)));
xlabel('f/Hz'),ylabel('H(f)'),title('f-H(f)');
% figure
% plot(fk(1:N/2),20*log10(abs(HH(1:N/2))));
% xlabel('f/Hz'),ylabel('20*log10(H(f))/dB'),title('f-H(f)');

end