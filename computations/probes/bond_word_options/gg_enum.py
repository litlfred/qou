import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import sys, itertools, json; sys.path.insert(0,'.')
from hecke_exact import *
from sympy import symbols, lambdify
from sympy.combinatorics import Permutation as Pm
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
mp.mp.dps=50
Q0=+Q_MP  # proton pin (registry)
R=Rep(6); qs=symbols('q'); F=V(0)*3+V(3)*3
trF,_=R.evaluate(F)
def perm(w):
    r=Pm(list(range(6)))
    for s in w: r=r*(Pm([[s,s+1]],size=6)*Pm([[s+1,s+2]],size=6))
    return r
out=[]
for L in range(1,7):
    for w in itertools.product([1,2],repeat=L):
        word=sum((V(s) for s in w),[])
        tr,chi=R.evaluate(F+word)
        mins=min((lambdify(qs,c.as_expr(),'mpmath')(Q0),m,rr) for m in chi for rr,c in enumerate(chi[m]))
        p=perm(w); cl=6-len(p.full_cyclic_form)
        L2=-mp.log(lambdify(qs,(tr/trF).as_expr(),'mpmath')(Q0))
        rec=dict(word=''.join(map(str,w)),len=L,cayley=cl,pass3=bool(mins[0]>=-mp.mpf(10)**-40),minchar=mp.nstr(mins[0],10),at=[mins[1],mins[2]],L2=mp.nstr(L2,12))
        out.append(rec); print(rec,flush=True)
atomic_write_json('gg_enum.json', out, indent=1, ensure_ascii=True)
