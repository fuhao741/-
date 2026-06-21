N = 1000; % number of data
mlevel = 4; % size of signal constellation
% This indicate how many constellation points you would have in I/Q plane
% QAM = 4, 16 QAM = 16 etc

% signal generation in bit stream
x = randi([0 1],N,1);

%plot first 50 bits
stem(x(1:50),'filled'); title('Signal Bit Stream'); xlabel('Bit Index'); ylabel('Binary Value');