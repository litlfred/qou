import sys,json,time
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
import modp
from modp import F,deficit
out={}
for p in (10007,10009):
    F.p=p; q=F(2)
    for n in (5,7,9,11):
        pos=set(); deg=set()
        for x in range(1,p):
            try:
                if deficit(n,q,F(x))[2]>0: pos.add(x)
            except AssertionError: deg.add(x)
            except ZeroDivisionError: deg.add(x)
        c=(q**(n-1)).v
        img=lambda x:(c*pow(x,-1,p))%p
        bad=[x for x in pos if img(x) not in pos and img(x) not in deg]
        out[f"{p},{n}"]={"positive":sorted(pos),"degenerate":len(deg),"counterexamples":bad}
        print(p,n,"positive",sorted(pos),"degenerate",len(deg),"counterexamples",bad,flush=True)
json.dump(out,open(__import__('os').path.join(__import__('os').path.dirname(__file__),'reflection_scan.out.json'),'w'))
