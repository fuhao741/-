function [data2] = Picture_Show(INPUT,L1,a1,a2,a3)

TEMP= zeros(1,L1);
for k=1:1:L1
    TEMP(k)=INPUT(k);
end

data=num2str(TEMP');
data=data';
data1=reshape(data,8,length(data)/8);
data2=reshape(bin2dec(data1'),a1,a2,a3);
figure

imshow(uint8(data2));
title('收到的图片');
end

