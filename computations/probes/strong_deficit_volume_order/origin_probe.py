import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_rows import X, load, pw, med, nstr, q0
d=load()
q=q0()  # exact q_0 cut from the production witness
zD=X(d['zD']); qi=lambda n:(q**n-q**-n)/(q-1/q)
c4=qi(3)/qi(2)**2
bands=[(16,40),(41,90),(91,150),(151,250)]
rs=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<16:continue
    f={k:X(r[k]) for k in['edge_unc','face','tet','hinge','Cc','shell','Bame']}
    s=(f['Bame']-f['face']-f['tet']-f['hinge']+f['Cc']-f['shell'])/f['edge_unc']
    rs.append(dict(A=A,s=s,c1=zD,c2=pw(zD,X(r['n_t'])/r['n_e']),c3=X(1)/2+X(N*Z)/A**2,c4=c4,u=X(2*N*Z)/A**2))
out={'c4':nstr(c4,8),'bands':{}}
for lo,hi in bands:
    b=[r for r in rs if lo<=r['A']<=hi]
    m={k:med([r[k] for r in b]) for k in['s','c1','c2','c3','c4','u']}
    out['bands'][f'{lo}-{hi}']={k:nstr(v,6) for k,v in m.items()}
    out['bands'][f'{lo}-{hi}']['rel_dev']={k:nstr(m[k]/m['s']-1,4) for k in['c1','c2','c3','c4']}
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/origin.result.json','w'),indent=1)
