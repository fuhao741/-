N = 1000; % number of data
mlevel = 4; % size of signal constellation
k = log2(mlevel); % number of bits per symbol 

% signal generation in bit stream
x = randi([0 1],N,1); 

% convert the bit stream into symbol stream
xsym = bi2de(reshape(x,k,length(x)/k).','left-msb'); 

% modulation
xmod = qammod(xsym,mlevel);
Tx_x = xmod;

% adding AWGN
SNR = 5;
Tx_awgn = awgn(Tx_x,SNR,'measured');

% Received signal
Rx_x = Tx_awgn;

%demodulation
Rx_x_demod = qamdemod(Rx_x,mlevel); 

%plot each steps
subplot(3,2,[1 2]);stem(xsym(1:50),'filled'); title('Transmitted Symbol');
subplot(3,2,3); plot(real(Tx_x),imag(Tx_x),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);
subplot(3,2,4); plot(real(Rx_x),imag(Rx_x),'go','MarkerFaceColor',[0,1,0]);
axis([-mlevel/2 mlevel/2 -mlevel/2 mlevel/2]);
subplot(3,2,[5 6]);stem(Rx_x_demod(1:50),'filled'); title('Recieved Symbol');