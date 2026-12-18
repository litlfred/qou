import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_rows import X, load, pw, med, spearman, nstr
d=load()
cn=json.load(open('computations/probes/strong_deficit_volume_order/edge-counts-per-nuclide.beta-thread.json'))
bu,bl=X(cn['b_unlike_MeV']),X(cn['b_like_MeV']);cn=cn['counts']
zD=X(d['zD']);h=X(1)/2
arms={'M0':(h,h),'M1':(1,h),'M2':(1,1),'M3':(h,1),'M4':(h,0),'M5':(0,h),'C2':None}
rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N;k=f'{A},{Z}'
    if A<91 or k not in cn:continue
    f={x:X(r[x]) for x in['face','tet','hinge','Cc','shell','Bame']}
    pn,l=cn[k];rows.append((A,Z,N,pn,l,f,pw(zD,X(r['n_t'])/r['n_e'])))
out={'n':len(rows)}
for lo,hi in[(91,150),(151,250)]:
    b=[x for x in rows if lo<=x[0]<=hi];res={}
    for nm,sh in arms.items():
        es=[];ae=[];i2=[]
        for A,Z,N,pn,l,f,c2 in b:
            su,sl=(c2,c2) if sh is None else sh
            B=su*bu*pn+sl*bl*l+f['face']+f['tet']+f['hinge']-f['Cc']+f['shell']
            e=f['Bame']-B;es.append(e/A);ae.append(abs(e)/f['Bame']*100);i2.append((X(N-Z)/A)**2)
        res[nm]=dict(mean_err=nstr(sum(ae)/len(ae),4),med_e_per_A=nstr(med(es),4),spearman_I2=nstr(spearman(es,i2),3))
    out[f'{lo}-{hi}']=dict(n=len(b),arms=res)
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/isospin.result.json','w'),indent=1)
