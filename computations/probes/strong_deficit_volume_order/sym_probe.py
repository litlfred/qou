import json, mpmath as mp
mp.mp.dps=40
d=json.load(open('computations/probes/binding_error_budget/rows_cache.json'))
ak=mp.mpf('13.142577');ka=mp.mpf('2.0270661');zD=mp.mpf(d['zD']);h=mp.mpf(1)/2
def rank(v):
    o=sorted(range(len(v)),key=lambda i:v[i]);r=[0]*len(v)
    for k,i in enumerate(o):r[i]=k
    return r
def sp(a,b):
    ra,rb=rank(a),rank(b);n=len(a);ma=mp.fsum(ra)/n;mb=mp.fsum(rb)/n
    return mp.fsum((x-ma)*(y-mb) for x,y in zip(ra,rb))/mp.sqrt(mp.fsum((x-ma)**2 for x in ra)*mp.fsum((y-mb)**2 for y in rb))
def med(v):
    v=sorted(v);n=len(v);return v[n//2] if n%2 else (v[n//2-1]+v[n//2])/2
rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<91:continue
    f={x:mp.mpf(r[x]) for x in['edge_unc','face','tet','hinge','Cc','shell','Bame']}
    rows.append((A,Z,N,f,zD**(mp.mpf(r['n_t'])/r['n_e'])))
out={}
for lo,hi in[(91,150),(151,250)]:
    b=[x for x in rows if lo<=x[0]<=hi];res={}
    for arm in['M0','C2']:
        for sy in['none','S2','S1']:
            ae=[];es=[];i2=[]
            for A,Z,N,f,c2 in b:
                s=h if arm=='M0' else c2
                B=s*f['edge_unc']+f['face']+f['tet']+f['hinge']-f['Cc']+f['shell']
                D=mp.mpf(abs(N-Z));pre=ak/(1+ka*mp.mpf(A)**(-mp.mpf(1)/3))
                if sy=='S2':B-=pre*D**2/A
                if sy=='S1':B-=2*pre*D*(D+2)/A
                e=f['Bame']-B;ae.append(abs(e)/f['Bame']*100);es.append(e/A);i2.append((D/A)**2)
            res[f'{arm}+{sy}']=dict(mean_err=mp.nstr(mp.fsum(ae)/len(ae),4),med_e_per_A=mp.nstr(med(es),4),spearman_I2=mp.nstr(sp(es,i2),3))
    out[f'{lo}-{hi}']=dict(n=len(b),arms=res)
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/sym.result.json','w'),indent=1)
