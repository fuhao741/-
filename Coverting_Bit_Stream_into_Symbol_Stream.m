N = 1000; % number of data
mlevel = 4; % size of signal constellation
k = log2(mlevel); % number of bits per symbol

% signal generation in bit stream
x = randi([0 1],N,1); 

% convert the bit stream into symbol stream
xsym = bi2de(reshape(x,k,length(x)/k).','left-msb');

%plot first 50 symbols
subplot(2,1,1);stem(x(1:200),'filled'); title('Signal Bit Stream');
xlabel('Bit Index'); ylabel('Binary Value');
subplot(2,1,2);stem(xsym(1:50),'filled'); title('Signal Symbol Stream');
xlabel('Symbol Index'); ylabel('Integer Value');