k = 4;
n = 7;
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
codeWord = encode(Msg,n,k,'hamming/binary')
decodedMsg = decode(codeWord,n,k,'hamming/binary')