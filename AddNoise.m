N = 1000; % number of data
mlevel = 4; % size of signal constellation
k = log2(mlevel); % number of bits per symbol 

% signal generation in bit stream
x = randi([0 1],N,1); 

% convert the bit stream into symbol stream
xsym = bi2de(reshape(x,k,length(x)/k).','left-msb'); 

% modulation
b = -2.*mod(xsym,k)+k-1;
a = 2.*floor(xsym./k)-k+1;
xmod = a + i.*b;
Tx_x = xmod;

% adding AWGN
SNR = 20;
Tx_awgn = awgn(Tx_x,SNR,'measured');

%plot constellation
subplot(1,2,1); plot(real(Tx_x),imag(Tx_x),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);
subplot(1,2,2); plot(real(Tx_awgn),imag(Tx_awgn),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);

SNR = 5;
Tx_awgn1 = awgn(Tx_x,SNR,'measured'); 

SNR = 10;
Tx_awgn2 = awgn(Tx_x,SNR,'measured');

SNR = 15;
Tx_awgn3 = awgn(Tx_x,SNR,'measured');

SNR = 20;
Tx_awgn4 = awgn(Tx_x,SNR,'measured'); 

%plot constellation
subplot(2,2,1); plot(real(Tx_awgn1),imag(Tx_awgn1),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);title('AWGN = 5dB');
subplot(2,2,2); plot(real(Tx_awgn2),imag(Tx_awgn2),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);title('AWGN = 10dB');
subplot(2,2,3); plot(real(Tx_awgn3),imag(Tx_awgn3),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);title('AWGN = 15dB');
subplot(2,2,4); plot(real(Tx_awgn4),imag(Tx_awgn4),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);title('AWGN = 20dB');