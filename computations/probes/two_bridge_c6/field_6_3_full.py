import sys, io, contextlib
sys.argv=['x']; sys.path[:0]=['..','../../substrate','../../']
import two_bridge_layered_nz_probe as P
from mpmath import mp, mpf, pi, pslq, mpc
mp.dps=50
with contextlib.redirect_stdout(io.StringIO()):
    tets,found,_=P.two_bridge_search("RRL","c6",vol_ref=None,max_solutions=10**6)
f=[x for x in found if x['nflat']==0][0]
sh=[mpc(z) for z in f['shapes']]
def minpoly(z,maxdeg=9):
    for d in range(1,maxdeg+1):
        v=[(z**k).real+pi*(z**k).imag for k in range(d+1)]
        rel=pslq(v,maxcoeff=10**4,maxsteps=10**6)
        if rel and abs(sum(rel[k]*z**k for k in range(d+1)))<mpf(10)**-35: return d,rel
    return None
print("probe digits: shapes agree to",mp.nstr(abs(sh[0]-sh[1]),3),"(pair equality)")
for z in {mp.nstr(z,20):z for z in sh}.values(): print(mp.nstr(z,25),minpoly(z))

import snappy
M=snappy.ManifoldHP('6_3'); M.set_precision if False else None
shs=[mpc(str(z.real()),str(z.imag())) for z in M.tetrahedra_shapes('rect')]
z=sh[0]
print("same field Q(z)? express each distinct snappy shape in the basis 1,z..z^5 of the probe field:")
for s in {mp.nstr(s,15):s for s in shs}.values():
    v=[ (z**k).real+pi*(z**k).imag for k in range(6)]+[s.real+pi*s.imag]
    rel=pslq(v,maxcoeff=10**5,maxsteps=10**6)
    ok= rel and rel[-1]!=0 and abs(sum(rel[k]*z**k for k in range(6))+rel[6]*s)<mpf(10)**-35
    print(mp.nstr(s,12), "in Q(z):",bool(ok), rel)
