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
z = de2bi(Rx_x_demod,'left-msb'); % Convert integers to bits.

% Convert z from a matrix to a vector.
Rx_x_BitStream = reshape(z.',prod(size(z)),1);

%Calculate BER
[number_of_errors,bit_error_rate] = biterr(x,Rx_x_BitStream)
fprintf('SNR=%d\n',SNR);
fprintf('bit_error_rate=%f',bit_error_rate);