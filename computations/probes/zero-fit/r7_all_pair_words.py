# R7: all-pair word profile Phi(s); exact (sympy) at the production q0, see exact_inputs.py
import itertools, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from exact_inputs import Q0, MEAS, fl
q=Q0; qi=1/q; HA=q-qi; z=q**3/(q**2+1)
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
            for _ in range(j-i):
                a,b=a*(c*HA+d)+b*c, a*c+b*d
            Phi+=sp.log(abs(z*a+b))
    pp=[k for k in range(4) if lab[perm[k]][0]=='p']
    res[pp[1]-pp[0]-1].append(Phi)
obs=MEAS["wexe_H2"]/MEAS["Be_H2"]
for name,f in (("R7a min",lambda v: min(v, key=fl)),("R7b mean",lambda v:sum(v)/len(v))):
    P=[f(res[s]) for s in range(3)]
    print(name,"Phi(s)=",[round(fl(x),6) for x in P])
    if fl(P[1])<fl(P[0]) and fl(P[1])<fl(P[2]):
        a=sp.log((P[0]-P[1])/(P[2]-P[1]))/2
        print(f"  a={fl(a):.4f}  pred omega_e x_e/B_e = {fl(a*a):.4f}  (H2 obs {fl(obs):.3f}, miss {fl(100*(obs/(a*a)-1)):+.1f} %)")
    else:
        print("  no minimum at s=1 -> FAIL")
