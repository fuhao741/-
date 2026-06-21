function [SIGNAL_OUT,NOISE] = add_noise(SIGNAL_IN,SNR)

NOISE=rand(size(SIGNAL_IN));
NOISE=NOISE-mean(NOISE);
signal_power=1/length(SIGNAL_IN)*sum(SIGNAL_IN.*SIGNAL_IN);
noise_variance = signal_power / ( 10^(SNR/10) );
NOISE=sqrt(noise_variance)/std(NOISE)*NOISE;
SIGNAL_OUT=SIGNAL_IN+NOISE;

end