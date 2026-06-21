k = 4;n = 7;
m = log2(n+1);
Msg = [0   0   0   0;
       1   0   0   0;
       0   1   0   0;
       1   1   0   0;
       0   0   1   0;
       1   0   1   0;
       0   1   1   0;
       1   1   1   0;
       0   0   0   1;
       1   0   0   1;
       0   1   0   1;
       1   1   0   1;
       0   0   1   1;
       1   0   1   1;
       0   1   1   1;
       1   1   1   1]
[parmat,genmat] = hammgen(m)
codeWord = encode(Msg,n,k,'linear/binary',genmat)
decodedMsg = decode(codeWord,n,k,'linear/binary',genmat)