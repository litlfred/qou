import sys
from pathlib import Path
R=Path(__file__).resolve().parents[3]
for p in ("tools/pyhecke/python","tools/qou-substrate/python","computations/substrate","computations/hecke","computations","computations/probes"):
    sys.path.insert(0,str(R/p))
import mpmath as mp
import chain_reaction_cascade_probe as P
from y_lambda_su_n import y_lambda_su_n
mp.mp.dps=40
q=mp.mpf(P.Q_50_DIGIT_STR); h=q-1/q
C6=P.Chars(6,q)
y={tuple(k):mp.mpf(v) for k,v in y_lambda_su_n(6,q,2).items()}
lams=[l for l,_,_ in C6.blocks]
def cont(l): return sum(j-i for i,r in enumerate(l) for j in range(r))
print("e:",{l:2*cont(l) for l in lams}, "y:",{l:mp.nstr(y[l],6) for l in lams})
for m in (0,1,2,3,4):
    w=P.joint([3,3],[],h)+P.bond(0,h)*m
    ch=C6.chi(w,("x",m))
    print(m,[mp.nstr(c,8) for c in ch], "trM",mp.nstr(sum(y[l]*c for l,c in zip(lams,ch)),8))
    wb=P.bond(0,h)*m
    if m: print("  bond alone",[mp.nstr(c,8) for c in C6.chi(wb,("b",m))])


def _perm_order(gens, n=6):
    """Order of the permutation the word becomes at q = 1 (each generator a transposition)."""
    start = list(range(n))
    p, k = start[:], 0
    while True:
        for g in gens:
            p[g], p[g + 1] = p[g + 1], p[g]
        k += 1
        if p == start:
            return k


print("classical orders: V =", _perm_order([0, 1]), " bond =", _perm_order([2, 3, 1, 2]))
