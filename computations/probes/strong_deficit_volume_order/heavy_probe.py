import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_rows import X, load, pw, med, spearman, nstr
d=load()
bands=[(16,40),(41,90),(91,150),(151,250)]
zD=X(d['zD']);rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<16:continue
    f={k:X(r[k]) for k in['edge_unc','face','tet','hinge','Cc','shell','Bwit','Bame']}
    cells=f['face']+f['tet']+f['hinge']
    Bc=pw(zD,X(r['n_t'])/r['n_e'])*f['edge_unc']+cells-f['Cc']+f['shell']
    rows.append(dict(A=A,e=f['Bame']-Bc,ep=f['Bame']-f['Bwit'],Ba=f['Bame'],Bc=Bc,shell=f['shell'],cells=cells,Cc=f['Cc'],I2=(X(N-Z)/A)**2,eu=f['edge_unc']))
out={}
for lo,hi in bands:
    b=[r for r in rows if lo<=r['A']<=hi]
    m=lambda k,sc:nstr(med([r[k]/(r['A'] if sc else 1) for r in b]),5)
    err=lambda key:nstr(sum(abs(r[key])/r['Ba'] for r in b)/len(b)*100,4)
    ee=[r['e']/r['A'] for r in b]
    out[f'{lo}-{hi}']=dict(n=len(b),err_prod=err('ep'),err_C2=err('e'),med_e_per_A=m('e',1),
      spearman={k:nstr(spearman(ee,[r[k]/(r['A'] if k!='I2' else 1) for r in b]),3) for k in['shell','cells','Cc','I2','eu']})
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/heavy.result.json','w'),indent=1)
