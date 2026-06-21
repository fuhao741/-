m = 4; n = 2^m-1; % Codeword length = 15
k = 11; % Message length
m = log2(n+1);
% Create 5 messages, k bits each.
[parmat,genmat] = hammgen(m)
Msg = randi([0,1],5,k)
codeWord = encode(Msg,n,k,'linear/binary',genmat)
decodedMsg = decode(codeWord,n,k,'linear/binary',genmat)