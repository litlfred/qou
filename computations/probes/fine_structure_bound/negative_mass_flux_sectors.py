"""N9: sign of the determinant on periodic squares, by total flux 2 pi n of the photon."""
import sys, os, numpy as np
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from negative_mass_sign import dets
for m,t in ((-.5,.01),(-.5,.1),(-.5,.3),(-.2,.3),(-.05,.3)):
    for L,k in ((8,200),(12,80),(16,40)):
        f=[(dets(L,m,t,k,True,n)[0].real<0).mean() for n in range(5)]
        w=np.array([(1 if n==0 else 2)*np.exp(-(2*np.pi*n)**2/(2*t*L*L)) for n in range(5)]); tail=2*np.exp(-(2*np.pi*5)**2/(2*t*L*L))/w.sum()
        print(f"m {m} t {t} side {L}: det<0 by n = 0..4:",*("%.3f"%x for x in f),f"| weight of n=0 {w[0]/w.sum():.2f}, all sectors {(w@f)/w.sum():.3f} (weight of the first one left out {tail:.0e})",flush=True)
