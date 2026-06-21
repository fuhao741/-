function [] = draw_filter(h,fs,N1,N2,my_figure,my_title)

[H,w]=freqz(h);%求离散系统频响特性
Hmax=max(abs(H));%幅频的最大值 

   figure(my_figure)
   subplot(1,N1,N2);
   plot(0.5*fs*w/pi,20*log10(abs(H)));%参数分别是归一化频率与幅值
   title(my_title);

end