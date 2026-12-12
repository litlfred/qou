import json, mpmath as mp
mp.mp.dps=40
d=json.load(open('computations/probes/binding_error_budget/rows_cache.json'))
cn=json.load(open('computations/probes/strong_deficit_volume_order/edge-counts-per-nuclide.beta-thread.json'))
bu,bl=mp.mpf(str(cn['b_unlike_MeV'])),mp.mpf(str(cn['b_like_MeV']));cn=cn['counts']
zD=mp.mpf(d['zD']);h=mp.mpf(1)/2
def rank(v):
    o=sorted(range(len(v)),key=lambda i:v[i]);r=[0]*len(v)
    for k,i in enumerate(o):r[i]=k
    return r
def sp(a,b):
    ra,rb=rank(a),rank(b);n=len(a);ma=mp.fsum(ra)/n;mb=mp.fsum(rb)/n
    return mp.fsum((x-ma)*(y-mb) for x,y in zip(ra,rb))/mp.sqrt(mp.fsum((x-ma)**2 for x in ra)*mp.fsum((y-mb)**2 for y in rb))
def med(v):
    v=sorted(v);n=len(v);return v[n//2] if n%2 else (v[n//2-1]+v[n//2])/2
arms={'M0':(h,h),'M1':(1,h),'M2':(1,1),'M3':(h,1),'M4':(h,0),'M5':(0,h),'C2':None}
rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N;k=f'{A},{Z}'
    if A<91 or k not in cn:continue
    f={x:mp.mpf(r[x]) for x in['face','tet','hinge','Cc','shell','Bame']}
    pn,l=cn[k];rows.append((A,Z,N,pn,l,f,zD**(mp.mpf(r['n_t'])/r['n_e'])))
out={'n':len(rows)}
for lo,hi in[(91,150),(151,250)]:
    b=[x for x in rows if lo<=x[0]<=hi];res={}
    for nm,sh in arms.items():
        es=[];ae=[];i2=[]
        for A,Z,N,pn,l,f,c2 in b:
            su,sl=(c2,c2) if sh is None else sh
            B=su*bu*pn+sl*bl*l+f['face']+f['tet']+f['hinge']-f['Cc']+f['shell']
            e=f['Bame']-B;es.append(e/A);ae.append(abs(e)/f['Bame']*100);i2.append((mp.mpf(N-Z)/A)**2)
        res[nm]=dict(mean_err=mp.nstr(mp.fsum(ae)/len(ae),4),med_e_per_A=mp.nstr(med(es),4),spearman_I2=mp.nstr(sp(es,i2),3))
    out[f'{lo}-{hi}']=dict(n=len(b),arms=res)
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/isospin.result.json','w'),indent=1)
