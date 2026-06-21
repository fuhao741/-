function [] = draw_fft(my_figure,my_title,N1,N2,input,fs)

    [YfreqDomain,frequencyRange] = centeredFFT(input,fs);
     figure(my_figure)
    subplot(1,N1,N2);
    stem(frequencyRange,((abs(YfreqDomain))));
    title(my_title);
    
end