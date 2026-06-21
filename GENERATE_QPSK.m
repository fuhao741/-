function [OUTPUT,u4] = GENERATE_QPSK(INPUT,fc,fs,rrcFilter,ENABLE_FLAG)

L=length(INPUT);
Length_h=length(rrcFilter);
% for i=1:L     
%     if INPUT(i)==0
%         INPUT(i)=-1;   
%     else
%         INPUT(i)=1;
%     end
% end
u4=zeros(1,L/2);
for j=1:1:L/2  
    u4(j)=INPUT(2*j-1)*2+INPUT(2*j);
end
    hMod = comm.RectangularQAMModulator(4); %#ok<*COMMQAMM>
    modmsg = step(hMod,u4'); % Modulate using QAM. % 映射后的基带信号
%     draw_fft(11,'原信号',2,1,modmsg,fs);
if contains(ENABLE_FLAG,'En')
    txSig=conv(modmsg,rrcFilter);
    txSig=txSig((Length_h+1)/2:length(txSig)-(Length_h-1)/2);
%     draw_fft(11,'低通后',2,2,txSig,fs);
else
     txSig=modmsg;
end

% txSig = filter(h1, 0, modmsg');  % 发送端的基带复波形信号

OUTPUT=zeros(1,length(INPUT)*10);
%调制，每两个码元，决定一次相位
for m=0:length(INPUT)/2-1
    if INPUT(2*m+1) == 0
        if INPUT(2*m+2) == 0
            OUTPUT(20*m+1:20*m+20)=real(txSig(m+1))*cos(2*pi*fc/fs*[20*m+1:20*m+20])+imag(txSig(m+1))*sin(2*pi*fc/fs*[20*m+1:20*m+20]);
        else
            OUTPUT(20*m+1:20*m+20)=real(txSig(m+1))*cos(2*pi*fc/fs*[20*m+1:20*m+20])+imag(txSig(m+1))*sin(2*pi*fc/fs*[20*m+1:20*m+20]);
        end
    else
        if INPUT(2*m+2) == 0
             OUTPUT(20*m+1:20*m+20)=real(txSig(m+1))*cos(2*pi*fc/fs*[20*m+1:20*m+20])+imag(txSig(m+1))*sin(2*pi*fc/fs*[20*m+1:20*m+20]);
        else
             OUTPUT(20*m+1:20*m+20)=real(txSig(m+1))*cos(2*pi*fc/fs*[20*m+1:20*m+20])+imag(txSig(m+1))*sin(2*pi*fc/fs*[20*m+1:20*m+20]);
        end
    end
end

end