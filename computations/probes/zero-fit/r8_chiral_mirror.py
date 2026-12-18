# R8: chiral mirror q0 <-> 1/q0 of the R7 profile; exact (sympy), see exact_inputs.py
import itertools, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from exact_inputs import Q0, fl
def prof(q):
    qi=1/q; HA=q-qi; z=q**3/(q**2+1)
    def cd(ti,tj,same):
        if same:
            if {ti[0],tj[0]}=={'p','e'}: return 1, -((q**5-qi**5)-HA)
            return 0,1
        if ti[0]==tj[0]: return 1,0
        return 1,-HA
    lab=[('p',1),('e',1),('p',2),('e',2)]
    res={0:[],1:[],2:[]}
    for perm in itertools.permutations(range(4)):
        Phi=sp.Integer(0)
        for i in range(4):
            for j in range(i+1,4):
                si,sj=lab[perm[i]],lab[perm[j]]
                c,d=cd(si[0]+str(si[1]),sj[0]+str(sj[1]),si[1]==sj[1])
                if c==0 and d==1: continue
                a,b=sp.Integer(0),sp.Integer(1)
                for _ in range(j-i): a,b=a*(c*HA+d)+b*c, a*c+b*d
                Phi+=sp.log(abs(z*a+b))
        pp=[k for k in range(4) if lab[perm[k]][0]=='p']
        res[pp[1]-pp[0]-1].append(Phi)
    return res
A,B=prof(Q0),prof(1/Q0)
agg={"min":lambda v: min(v, key=fl),"mean":lambda v:sum(v)/len(v)}
for rname,sides in (("R8a",(A,A,B)),("R8b",(B,A,A))):
    for an,f in agg.items():
        P=[f(sides[s][s]) for s in range(3)]
        out=f"{rname} {an}: Phi(s)={[round(fl(x),5) for x in P]}"
        if fl(P[1])<fl(P[0]) and fl(P[1])<fl(P[2]):
            a=sp.log((P[0]-P[1])/(P[2]-P[1]))/2; out+=f"  a={fl(a):+.4f} pred {fl(a*a):.4f} vs H2 1.994"
        else: out+="  no minimum at s=1 -> FAIL"
        print(out)
