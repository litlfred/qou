from mpmath import mp, mpf, pi, pslq, mpc
import snappy
mp.dps=60
def minpoly(z,maxdeg=12,maxc=10**5):
    for d in range(1,maxdeg+1):
        v=[(z**k).real+pi*(z**k).imag for k in range(d+1)]
        rel=pslq(v,maxcoeff=maxc,maxsteps=10**6)
        if rel and all(abs(sum(rel[k]*z**k for k in range(d+1)))<mpf(10)**-40 for _ in [0]):
            return d,rel
    return None
probe=[mpc('0.108378285975625650356376257246','0.818890683154354145227553976688'),mpc('0.5','1.37764256456629103167921916514')]
M=snappy.ManifoldHP('6_3')
sn=[mpc(complex(0)) for _ in []]
sh=M.tetrahedra_shapes('rect')
print("probe shapes (30 digits as printed; recomputed at 50 in shapes_6_3.py):")
for z in probe: print(" ",z,minpoly(z))
print("snappy 6_3 shapes:")
for z in sh[:3]:
    zz=mpc(str(z.real()),str(z.imag())) if hasattr(z,'real') else mpc(z)
    print(" ",zz,minpoly(zz))
