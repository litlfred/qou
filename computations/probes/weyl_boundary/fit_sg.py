"""Exploratory (not preregistered): effective surface coefficient sg of GN and GD low levels. No nuclear data."""
import os, sys, json
sys.argv=[sys.argv[0]]
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"boundary_probe.py")).read().split("out = {}")[0])
res={}
for A in (20,60,140):
    for kind in ("GN","GD"):
        ne,lv=spectrum(A,kind); nl=max(6,A//10); best=None
        for i in range(-20,41):
            sg=mp.mpf(i)/10
            if sg<0 and False: pass
            try:
                e=[]
                for j in range(nl):
                    kg=mp.sqrt(max(lv[j],0)/4)
                    if kind=="GN" and j==0: continue
                    kk=kj(A,ne,sg,j) if sg>=-1 else None
                    if kk is None: raise ValueError
                    e.append(abs(kg-kk)/kk)
            except Exception: continue
            m=mp.fsum(e)/len(e)
            if best is None or m<best[1]: best=(sg,m)
        res[f"{A}{kind}"]={"sg_best":mp.nstr(best[0],3),"err":mp.nstr(best[1],4)}; print(A,kind,res[f"{A}{kind}"],flush=True)
json.dump(res,open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"fit_sg.json"),"w"),indent=1)
