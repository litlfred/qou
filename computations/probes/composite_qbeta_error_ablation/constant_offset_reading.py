#!/usr/bin/env python3
"""Is the ~3 MeV per-transition constant in the composite Q_beta residual a term of its own?
Diagnostic reading only (never wired). Same data as composite_qbeta_error_ablation_probe.py."""
import json
import mpmath as mp
from qou_substrate.precision import set_compute_dps

set_compute_dps(50)  # same precision as composite_qbeta_error_ablation_probe.py; raised before any mpf is built


M=lambda x: mp.mpf(str(x))
mt=json.loads(open('computations/mass-table-comprehensive.witness.json').read(),parse_float=str)
ame=json.loads(open('computations/data/ame2020.json').read(),parse_float=str)
rows={(int(r['Z']),int(r['N'])):r for r in mt['data']['rows']}
az={(int(e['Z']),int(e['N'])):e for e in ame['entries']}
def bame(z,n):
    e=az.get((z,n))
    if e is None or e.get('binding_energy_per_A_estimated') or e.get('binding_energy_total_keV') is None: return None
    return M(e['binding_energy_total_keV'])/1000
T=[]
for e in ame['entries']:
    z,n,a=int(e['Z']),int(e['N']),int(e['A'])
    if a<2 or e.get('beta_decay_energy_estimated') or e.get('beta_decay_energy_keV') is None: continue
    q=M(e['beta_decay_energy_keV'])/1000
    if q<=mp.mpf('0.01'): continue
    p,d=rows.get((z,n)),rows.get((z+1,n-1))
    if not p or not d or not p.get('B_pred_MeV') or not d.get('B_pred_MeV'): continue
    bp,bd=bame(z,n),bame(z+1,n-1)
    if bp is None or bd is None: continue
    T.append(dict(Z=z,N=n,A=a,Q=q,y=(M(d['B_pred_MeV'])-bd)-(M(p['B_pred_MeV'])-bp),
       ys=(M(d['B_pred_MeV'])+M(d['E_C_corpus_MeV']))-(M(p['B_pred_MeV'])+M(p['E_C_corpus_MeV'])),
       ec=M(d['E_C_corpus_MeV'])-M(p['E_C_corpus_MeV'])))
def ls(X,y):
    k=len(X[0]);A=mp.matrix(k,k);b=mp.matrix(k,1)
    for xi,yi in zip(X,y):
        for i in range(k):
            b[i]+=xi[i]*yi
            for j in range(k): A[i,j]+=xi[i]*xi[j]
    be=mp.lu_solve(A,b); r=[yi-mp.fsum(be[i]*xi[i] for i in range(k)) for xi,yi in zip(X,y)]
    return be, mp.sqrt(mp.fsum(x**2 for x in r)/len(r))
def sh(t,extra):
    z,n,a=t['Z'],t['N'],mp.mpf(t['A'])
    asym=(mp.mpf((n-z-2)**2)-mp.mpf((n-z)**2))/a
    pair=lambda zz,nn:(1 if zz%2==0 and nn%2==0 else -1 if zz%2 and nn%2 else 0)/mp.sqrt(a)
    base=[asym,pair(z+1,n-1)-pair(z,n),(mp.mpf((z+1)*z)-z*(z-1))/mp.cbrt(a)]
    ex={'const':mp.mpf(1),'A^-1/3':1/mp.cbrt(a),'wigner':(mp.mpf(abs(n-z-2))-abs(n-z))/a,
        'surfsym':(mp.mpf((n-z-2)**2)-mp.mpf((n-z)**2))/a/mp.cbrt(a)}
    return base+[ex[x] for x in extra]
y=[t['y'] for t in T]
for extra in ([],['const'],['A^-1/3'],['wigner'],['surfsym'],['const','surfsym'],['const','wigner'],['surfsym','wigner']):
    be,rms=ls([sh(t,extra) for t in T],y)
    print(extra,[mp.nstr(b,5) for b in be],'rms',mp.nstr(rms,5))
# constant by N-Z bins, after asym+pair+coul (no const)
be,_=ls([sh(t,[]) for t in T],y)
import collections
bins=collections.defaultdict(list)
for t in T:
    r=t['y']-mp.fsum(be[i]*x for i,x in enumerate(sh(t,[])))
    bins[min((t['N']-t['Z'])//10,6)].append(r)
for k in sorted(bins):
    s=sorted(bins[k]);print('N-Z bin',k*10,len(s),mp.nstr(s[len(s)//2],4))
# A-bands raw strong step vs coulomb step
