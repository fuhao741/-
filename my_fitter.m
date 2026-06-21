function [h] = my_fitter(N,fs,fc,Tb,alpha,type)
% Tb=2*Tb;
% fc=fc/2;
K=(-(N-1)/2:(N-1)/2);%频率采样，取点
n=(-(N-1)/2:(N-1)/2); 
f=K*fs/N;%频率抽样
f1=(1-alpha)/(2*Tb);
f2=(1+alpha)/(2*Tb);
Hf=zeros(1,N);  %升余弦滚降滤波器频率响应抽样函数
for i=1:N
    if(abs(f(i))<=f1)
             Hf(i)=1;
%               Hf(i)=Tb/2*(1+cos(pi*Tb/alpha*((2*f1-abs(f(i)))-(1-alpha)/(2*Tb))));
    elseif(abs(f(i))<=f2)                
              Hf(i)=1/2*(1+cos(pi*Tb/alpha*(abs(f(i))-(1-alpha)/(2*Tb))));
    else
        Hf(i)=0;
    end
end
HF=sqrt(Hf);
h=1/N*HF*exp(1j*2*pi/N*K'*n);

N=length(h);
t=0:1:N-1;    
if(type=="RECEIVE_COS")
    h=h.*cos(2*pi*fc*t/fs);
    HH = fft(h);
    HH=HH/max(HH);
    ht = ifft(HH);
    h=ht;
    
elseif(type=="RECEIVE_SIN")
    h=h.*cos(2*pi*fc*t/fs);
 
    HH = fft(h);
    HH=HH/max(HH);
    ht = ifft(HH);
    h=ht;
end

[H,w]=freqz(h);%求离散系统频响特性
Hmax=max(abs(H));%幅频的最大值 
hmax=max(real(h));%幅频的最大值 

% figure
% plot(0.5*fs*w/pi,20*log10(abs(H)));%参数分别是归一化频率与幅值
% xlabel('频率/HZ');ylabel('增益/分贝');title('滤波器的增益响应');
% figure
% plot(fs*w/pi,abs(H)/Hmax);title('归一化的幅频特性');xlabel('频率/HZ');ylabel('Hw');
% figure
% stem((real(h)),'.');xlabel('m');ylabel('nm');
% title('匹配滤波器时域单位冲击响应波形');

end