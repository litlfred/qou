import numpy as np, math, sys
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from continuum_check import F, axes
BETAS=[round(-0.25+0.025*k,3) for k in range(23)]
b=np.array(BETAS); M=np.stack([0.5*b*b,b**3/6],1)
out={}
for k,u in axes.items():
    ys=np.array([F(x*math.sqrt(5/(4*math.pi)),u,'leg',N=1200,M=2400) for x in BETAS])
    y=ys-ys[BETAS.index(0.0)]
    (K2,K3),*_=np.linalg.lstsq(M,y,rcond=None)
    out[k]=4*math.pi/5*K2/ys[BETAS.index(0.0)]
    print(k,'probe-style continuum kappa %.4f'%out[k],flush=True)
L={'100':6/21,'110':48/105,'111':72/280}
ka=sum(L[a]*out[a] for a in L); print('leb26 %.4f aniso %.3f'%(ka,(out['111']-out['100'])/ka))
