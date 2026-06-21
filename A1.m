hMod = 
  comm.QPSKModulator - 属性:
       PhaseOffset: 0.7854
          BitInput: true
     SymbolMapping: 'Gray'
    OutputDataType: 'double'
channel =
             ChannelType: 'Rayleigh'
       InputSamplePeriod: 1.0000e-03
         DopplerSpectrum: [1×1 doppler.jakes]
         MaxDopplerShift: 2
              PathDelays: [0 2.0000e-05 0]
           AvgPathGaindB: [0 -10 -30]
      NormalizePathGains: 1
            StoreHistory: 0
          StorePathGains: 0
               PathGains: [0.6357 + 0.0856i 0.3803 - 0.1181i 0.0059 + 0.0127i]
      ChannelFilterDelay: 1
    ResetBeforeFiltering: 1
     NumSamplesProcessed: 0