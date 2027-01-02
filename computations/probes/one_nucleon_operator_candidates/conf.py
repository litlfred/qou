exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'q_oscillator_scan.py')).read().split("for tau in")[0])
import math
# for each condition pair (in,out) the constraint on kappa: base_out - base_in - kap*(ls_out-ls_in) >0
def cons(q):
    lo=[];hi=[]
    for S in sets:
        for a in [L for L in levels if S(L)]:
            for b in [L for L in levels if not S(L)]:
                ba=E(*a,q,0); bb=E(*b,q,0)
                la=a[1]/2 if a[2]>0 else -(a[1]+1)/2; lb=b[1]/2 if b[2]>0 else -(b[1]+1)/2
                d=lb-la; c=bb-ba  # need c - kap*d > 0
                if d>0: hi.append((c/d,a,b))
                elif d<0: lo.append((c/d,a,b))
                elif c<=0: lo.append((math.inf,a,b))
    return max(lo),min(hi)
for t in [0.045,0.0533,0.06,0.1043]:
    print(t,cons(math.exp(t)))
