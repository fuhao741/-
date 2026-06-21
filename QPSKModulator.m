data = randi([0 1],100,1);    
hMod = comm.QPSKModulator('BitInput',true)
hMod.PhaseOffset = 0;
modData = step(hMod, data);
scatterplot(modData)