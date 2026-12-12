import json, mpmath as mp
mp.mp.dps=40
d=json.load(open('computations/probes/binding_error_budget/rows_cache.json'))
bands=[(16,40),(41,90),(91,150),(151,250)]
def med(v):
    v=sorted(v);n=len(v);return v[n//2] if n%2 else (v[n//2-1]+v[n//2])/2
def rank(v):
    o=sorted(range(len(v)),key=lambda i:v[i]);r=[0]*len(v)
    for k,i in enumerate(o):r[i]=k
    return r
def sp(a,b):
    ra,rb=rank(a),rank(b);n=len(a);ma=mp.fsum(ra)/n;mb=mp.fsum(rb)/n
    c=mp.fsum((x-ma)*(y-mb) for x,y in zip(ra,rb));return c/mp.sqrt(mp.fsum((x-ma)**2 for x in ra)*mp.fsum((y-mb)**2 for y in rb))
zD=mp.mpf(d['zD']);rows=[]
for r in d['rows']:
    Z,N=r['Z'],r['N'];A=Z+N
    if A<16:continue
    f={k:mp.mpf(r[k]) for k in['edge_unc','face','tet','hinge','Cc','shell','Bwit','Bame']}
    cells=f['face']+f['tet']+f['hinge']
    Bc=zD**(mp.mpf(r['n_t'])/r['n_e'])*f['edge_unc']+cells-f['Cc']+f['shell']
    rows.append(dict(A=A,e=f['Bame']-Bc,ep=f['Bame']-f['Bwit'],Ba=f['Bame'],Bc=Bc,shell=f['shell'],cells=cells,Cc=f['Cc'],I2=(mp.mpf(N-Z)/A)**2,eu=f['edge_unc']))
out={}
for lo,hi in bands:
    b=[r for r in rows if lo<=r['A']<=hi]
    m=lambda k,sc:mp.nstr(med([r[k]/(r['A'] if sc else 1) for r in b]),5)
    err=lambda key:mp.nstr(mp.fsum(abs(r[key])/r['Ba'] for r in b)/len(b)*100,4)
    ee=[r['e']/r['A'] for r in b]
    out[f'{lo}-{hi}']=dict(n=len(b),err_prod=err('ep'),err_C2=err('e'),med_e_per_A=m('e',1),
      spearman={k:mp.nstr(sp(ee,[r[k]/(r['A'] if k!='I2' else 1) for r in b]),3) for k in['shell','cells','Cc','I2','eu']})
print(json.dumps(out,indent=1));json.dump(out,open('computations/probes/strong_deficit_volume_order/heavy.result.json','w'),indent=1)
