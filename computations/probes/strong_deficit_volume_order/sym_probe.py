import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_rows import X, load, pw, med, spearman, nstr
d=load()
# Preregistered symmetry-term constants (PREREGISTRATION_SYM.md), read as exact rationals.
ak=X('13.142577');ka=X('2.0270661');zD=X(d['zD']);h=X(1)/2
rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<91:continue
    f={x:X(r[x]) for x in['edge_unc','face','tet','hinge','Cc','shell','Bame']}
    rows.append((A,Z,N,f,pw(zD,X(r['n_t'])/r['n_e'])))
out={}
for lo,hi in[(91,150),(151,250)]:
    b=[x for x in rows if lo<=x[0]<=hi];res={}
    for arm in['M0','C2']:
        for sy in['none','S2','S1']:
            ae=[];es=[];i2=[]
            for A,Z,N,f,c2 in b:
                s=h if arm=='M0' else c2
                B=s*f['edge_unc']+f['face']+f['tet']+f['hinge']-f['Cc']+f['shell']
                D=X(abs(N-Z));pre=ak/(1+ka*pw(X(A),X(-1)/3))
                if sy=='S2':B-=pre*D**2/A
                if sy=='S1':B-=2*pre*D*(D+2)/A
                e=f['Bame']-B;ae.append(abs(e)/f['Bame']*100);es.append(e/A);i2.append((D/A)**2)
            res[f'{arm}+{sy}']=dict(mean_err=nstr(sum(ae)/len(ae),4),med_e_per_A=nstr(med(es),4),spearman_I2=nstr(spearman(es,i2),3))
    out[f'{lo}-{hi}']=dict(n=len(b),arms=res)
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/sym.result.json','w'),indent=1)
