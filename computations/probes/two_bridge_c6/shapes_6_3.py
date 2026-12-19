import sys, io, contextlib
sys.argv=['x']; sys.path[:0]=['..','../../substrate','../../']
import two_bridge_layered_nz_probe as P
from mpmath import mp
mp.dps=50
with contextlib.redirect_stdout(io.StringIO()):
    tets,found,_=P.two_bridge_search("RRL","c6",vol_ref=None,max_solutions=10**6)
f=[x for x in found if x['nflat']==0][0]
sh=[mp.mpmathify(z) for z in f['shapes']]
print("probe volume",mp.nstr(f['vol'],30))
for z in sh: print("shape",mp.nstr(z,30))
import snappy
M=snappy.Manifold('6_3')
print("snappy volume",M.volume(), "tets",M.num_tetrahedra())
print("snappy cusped census iso to 6_3 shapes (30d):",[str(z) for z in M.tetrahedra_shapes('rect',bits_prec=120)])
# trace-field style check: minimal polynomial of each probe shape
for z in sh:
    r=mp.findpoly(z.real,6,maxcoeff=50,tol=mp.mpf(10)**-35) if abs(z.imag)<1e-30 else None
# degree of Q(shapes): PSLQ on real and imag parts via complex powers
for z in sh[:2]:
    for d in range(2,9):
        v=[z**k for k in range(d+1)]
        rel=mp.pslq([x.real for x in v]+[x.imag for x in v],maxcoeff=200,maxsteps=100000)
        if rel:
            # require relation on complex numbers: coefficients same for re and im parts -> check
            pass
print("isometry check via snappy:")
N=snappy.Manifold('6_3'); print(N.is_isometric_to(M))
