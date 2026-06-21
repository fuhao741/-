function [OUTPUT,COS_SIN] = Demodulation_QPSK(INPUT,fc,fs,h2,h3,ENABLE_FLAG)

L=length(INPUT);
Length_h=length(h2);

R_COS=conv(INPUT,h2);
R_COS=R_COS((Length_h+2)/2:length(R_COS)-(Length_h-2)/2);
R_SIN=conv(INPUT,h3);
R_SIN=R_SIN((Length_h+2)/2:length(R_SIN)-(Length_h-2)/2);
COS_SIN=R_COS;

if contains(ENABLE_FLAG,'En')
    dataQ=R_COS.*cos(2*pi*fc/fs*[1:length(INPUT)]);
    dataI=-R_SIN.*sin(2*pi*fc/fs*[1:length(INPUT)]);%同步解调
else
    dataQ=INPUT.*cos(2*pi*fc/fs*[1:length(INPUT)]);
    dataI=INPUT.*sin(2*pi*fc/fs*[1:length(INPUT)]);%同步解调
end

Num1 = LOWPASS;
fq = filter(Num1,dataQ);
fi = filter(Num1,dataI);

sq=zeros(1,length(fq));
si=zeros(1,length(fi));
if contains(ENABLE_FLAG,'En')
for k1=1:length(fq)%判决
    if fq(k1)>0
        sq(k1)=1;
    else
        sq(k1)=0;
    end
     if fi(k1)>0
        si(k1)=1;
    else
        si(k1)=0;
     end
end
else
    for k1=1:length(fq)%判决
    if fq(k1)>0
        sq(k1)=1;
    else
        sq(k1)=0;
    end
     if fi(k1)>0
        si(k1)=0;
    else
        si(k1)=1;
     end
     end
end

sq1=sq(91:20:length(sq));
si1=si(91:20:length(si));%抽取，20分频抽取
OUTPUT=zeros(1,2*length(sq1));

for k2=1:length(sq1)
    OUTPUT(2*k2-1:2*k2)=[sq1(k2),si1(k2)];%串并转换
end
end