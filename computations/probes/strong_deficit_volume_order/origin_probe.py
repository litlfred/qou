import json, mpmath as mp
mp.mp.dps=40
d=json.load(open('computations/probes/binding_error_budget/rows_cache.json'))
q=None
import sys; sys.path.insert(0,'tools/qou-substrate/python')
from qou_substrate import constants as K
q=K.q_at() if callable(getattr(K,'q_at',None)) else K.Q
q=mp.mpf(str(q)) if not isinstance(q,mp.mpf) else q
zD=mp.mpf(d['zD']); qi=lambda n:(q**n-q**-n)/(q-1/q)
c4=qi(3)/qi(2)**2
bands=[(16,40),(41,90),(91,150),(151,250)]
def med(v):
    v=sorted(v);n=len(v);return v[n//2] if n%2 else (v[n//2-1]+v[n//2])/2
rs=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<16:continue
    f={k:mp.mpf(r[k]) for k in['edge_unc','face','tet','hinge','Cc','shell','Bame']}
    s=(f['Bame']-f['face']-f['tet']-f['hinge']+f['Cc']-f['shell'])/f['edge_unc']
    rs.append(dict(A=A,s=s,c1=zD,c2=zD**(mp.mpf(r['n_t'])/r['n_e']),c3=mp.mpf(1)/2+mp.mpf(N*Z)/A**2,c4=c4,u=mp.mpf(2*N*Z)/A**2))
out={'c4':mp.nstr(c4,8),'bands':{}}
for lo,hi in bands:
    b=[r for r in rs if lo<=r['A']<=hi]
    m={k:med([r[k] for r in b]) for k in['s','c1','c2','c3','c4','u']}
    out['bands'][f'{lo}-{hi}']={k:mp.nstr(v,6) for k,v in m.items()}
    out['bands'][f'{lo}-{hi}']['rel_dev']={k:mp.nstr(m[k]/m['s']-1,4) for k in['c1','c2','c3','c4']}
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/origin.result.json','w'),indent=1)
