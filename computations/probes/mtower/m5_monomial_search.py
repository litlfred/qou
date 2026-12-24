"""M5: search Laurent monomials R = Prod_j Jt_j^{e_j}, e_j in [-2,2], j = 1..4, for R >= 1 (fidelity x <= 1) on nine test links.
Run from the repository root: python3 computations/probes/mtower/m5_monomial_search.py"""
import sys, itertools
sys.argv=["x"]; sys.path[:0]=["computations/probes/mtower","computations"]
import m5_multiplicative_chart_probe as M
SIG,SINV,mp=M.SIG,M.SINV,M.mp
T={"Hopf+":([SIG(0)]*2,2),"Hopf-":([SINV(0)]*2,2),"trefoil":([SIG(0)]*3,2),"trefoil-":([SINV(0)]*3,2),
   "fig8":([SIG(0),SINV(1),SIG(0),SINV(1)],3),"T(2,4)":([SIG(0)]*4,2),"5_1":([SIG(0)]*5,2),
   "G cell":(M.P.F2C.WG,3),"P":(M.P.F2C.WP,3)}
J={}
for nm,(w,n) in T.items():
    J[nm]=[M.Jt(w,n,j) for j in range(1,5)]
    print(nm,[mp.nstr(v,8) for v in J[nm]])
good=[]
for e in itertools.product(range(-2,3),repeat=4):
    if not any(e): continue
    ok=True; mn=mp.inf
    for nm in J:
        r=mp.mpf(1)
        for v,ej in zip(J[nm],e): r*=v**ej
        if not (r>=1): ok=False;break
        mn=min(mn,r)
    if ok: good.append((e,mn))
print("monomials with R>=1 on all test links:",len(good))
for g in good[:20]: print(g[0],mp.nstr(g[1],8))
