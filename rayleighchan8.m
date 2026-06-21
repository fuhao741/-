data = randi([0 1],20000,1);       
hMod = comm.QPSKModulator('BitInput',true)
hMod.PhaseOffset = 0;
modData = step(hMod, data); 
channel = rayleighchan(1/1000,2,[0 2e-5 0],[0 -10 -30])
rcvData = filter(channel,modData);      % Pass signal through channel
% Plot power of faded signal, versus sample number.
range = 400:600;
subplot(3,2,1); plot(real(modData(range)),imag(modData(range)),'ro','MarkerFaceColor',[1 0 0]);
axis([-4 4 -4 4]);
subplot(3,2,2); plot(real(rcvData(range)),imag(rcvData(range)),'ro','MarkerFaceColor',[1 0 0]);
axis([-4 4 -4 4]);
subplot(3,2,[3 4]); plot(20*log10(abs(modData)));
subplot(3,2,[5 6]); plot(20*log10(abs(rcvData)));