import sympy as sp, sys
sys.path.insert(0,'/tmp/claude-0/zprobe')
from lead import R, lead, q
bad=0
for n in range(2,9):
    for y in range(n+1):
        for x in range(n+1):
            f=R(n,y,x); s=x+y-n; h=s*(s-1) if s>=1 else 0
            v,c=lead(f)
            if (v,c)!=(2*x*y-h,(-1)**max(0,s)): bad+=1; print('pattern fails',n,y,x,v,c)
            if sp.cancel(f-f.subs(q,1/q))!=0: bad+=1; print('not invariant',n,y,x)
    print('n',n,'ok' if not bad else bad,flush=True)
