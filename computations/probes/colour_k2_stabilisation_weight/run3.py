from run import *
import json
res=[]
for q in (F(2),F(3,2)):
    for u,lab in ((q**2,"N=2"),(F(5,3),"generic u")):
        p=pred(q,u); print(f"q={q} {lab} pred+ {p[0]} pred- {p[1]}",flush=True)
        betas=[[1,2],[1,-2],[-1,2,1],[2,2,1],[1,-1]] if q==F(2) else [[1,2],[1,-2]]
        res+=[(str(q),)+r+(str(p[0]),str(p[1])) for r in case(q,u,betas,lab)]
json.dump(res,open("result.json","w"),indent=1)
ok=all((r[4]==r[-2]) if int(r[3])==1 else (r[4]==r[-1]) for r in res)
print("ALL MATCH PREDICTION:",ok, "n runs",len(res))
