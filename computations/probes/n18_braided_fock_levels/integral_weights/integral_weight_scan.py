import sys,time,json
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
import modp
from modp import F,deficit
res={}
for p in (1000003,):
    F.p=p; q=F(2)
    lams=list(range(-1,-9,-1))
    s=None
    for x in range(2,p):
        if x*x%p==2: s=x;break
    for lam in lams+(['-1/2','-3/2'] if s else []):
        if isinstance(lam,int): t=q**lam
        else: t=(F(s)**{'-1/2':-1,'-3/2':-3}[lam])
        row=[]
        for n in range(0,16):
            try: row.append(deficit(n,q,t)[2])
            except AssertionError: row.append('X')
        res[str(lam)]=row; print(lam,row,flush=True)
json.dump(res,open('/tmp/claude-0/intw.json','w'))
