function x_sync = sync_two_signals( x_resampled,x_training_wave,idx )
[hicorrI,lagsiI]=xcorr(x_resampled,x_training_wave);
[~,offsetindex]=max((hicorrI));
for n = 2 : idx
    hicorrI(offsetindex) = -inf;
    [~,offsetindex]=max(hicorrI);
end
h=1;    
x_sync=x_resampled(lagsiI(offsetindex)+h:lagsiI(offsetindex)+length(x_training_wave)+h-1);
end

