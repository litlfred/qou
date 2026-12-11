from fractions import Fraction as F
import json, itertools
R=0.8957
A=[]
for k in range(1,12,2):
    t=F(k,2); yQ=t/3
    lep=(F(1,2)-t,-F(1,2)-t)
    A.append(dict(t=str(t),lepton_charges=[str(x) for x in lep],integral=all(x.denominator==1 for x in lep),
      neutral=any(x==0 for x in lep),quark_charges=[str(F(1,2)+yQ),str(-F(1,2)+yQ)],coef=str(4*t*t),
      deltaRV_diag=0.0225064+(float(4*t*t)-1)*0.0050296))
import pathlib
_w1 = json.load(open(pathlib.Path(__file__).resolve().parent.parent.parent / 'i6-trace-convention-pin.witness.json'))['result']['convention_A_Fbor']['abs_trM_beta_Bor']
tr=dict(W1=float(_w1),W2=0.997126395046,W3=0.610927413768,W4=0.402467871682)
d3=dict(W1=0.16699,W2=0.81663,W3=0.62043,W4=0.78932)
c={}
for a,b in itertools.permutations(tr,2): c[f"{a}/{b}"]=tr[a]/tr[b]
for w in d3: c[f"1-D3/N {w}"]=1-d3[w]
for w in tr: c[f"tr {w}"]=tr[w]
hits={k:v for k,v in c.items() if abs(v/R-1)<1e-3}
out=dict(A=A,B_trials=len(c),B_hits=hits,B_nearest=sorted(((abs(v/R-1),k,v) for k,v in c.items()))[:3])
json.dump(out,open('result.json','w'),indent=1); print(json.dumps(out,indent=1))
