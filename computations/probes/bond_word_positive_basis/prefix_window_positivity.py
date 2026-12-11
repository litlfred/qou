"""prefix_window_positivity.py — Gelfand–Tsetlin diagonal of the nucleon factor V^3 on every 3-box window.

The GT diagonal of the prefix x = prod_a V(3a)^3 factors over nucleon windows: <T|x|T> = prod_a
<T_a|V^3|T_a>, where T_a is the 3-box skew window of T on strands 3a..3a+2 (each factor moves only those
three path steps). This script computes the diagonal of V^3 on every two-row skew window starting at shape
(a, b), a, b < 40, and prints the smallest entry at several q. At q0 every entry is >= 0.98; at q = 1.6 some
are negative. float64. Nothing fitted; AME not read.
"""
import numpy as np, itertools
from qou_substrate.constants import Q_MP
def qint(n,q): return (q**n-q**-n)/(q-1/q)
def local(a,b,q):
    # sequences of 3 row choices from shape (a,b); group by endpoint
    mods={}
    for seq in itertools.product((0,1),repeat=3):
        r0,r1=a,b; c=[]; ok=True
        for r in seq:
            if r==0: c.append(r0); r0+=1
            else:
                if r1+1>r0: ok=False;break
                c.append(r1-1); r1+=1
        if ok: mods.setdefault((r0,r1),[]).append((seq,c))
    out={}
    for end,vs in mods.items():
        n=len(vs); idx={v[0]:k for k,v in enumerate(vs)}
        gens=[]
        for i in range(2):
            M=np.zeros((n,n))
            for k,(seq,c) in enumerate(vs):
                d=c[i+1]-c[i]; M[k,k]=q**d/qint(d,q)
                if seq[i]!=seq[i+1]:
                    s=list(seq); s[i],s[i+1]=s[i+1],s[i]; s=tuple(s)
                    if s in idx: M[idx[s],k]=1.0 if seq[i]==0 else 1-1/qint(d,q)**2
            gens.append(M)
        V=np.linalg.inv(gens[1])@gens[0]
        out[end]=np.diag(np.linalg.matrix_power(V,3))
    return out
for q in [float(Q_MP),1.3,1.6,2.0,3.0]:
    mn=9; arg=None
    for a in range(0,40):
        for b in range(0,a+1):
            for end,dg in local(a,b,q).items():
                if dg.min()<mn: mn=dg.min(); arg=(a,b,end,dg)
    print(q,mn,arg)
