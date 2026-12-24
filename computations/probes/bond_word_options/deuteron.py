import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import sys, json; sys.path.insert(0,'.')
from hecke_exact import *
from sympy import factor, symbols, series, log, nsimplify, Poly
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
mp.mp.dps=60
Q0=+Q_MP  # proton pin (registry)
R=Rep(6)
F=V(0)*3+V(3)*3
trF,chiF=R.evaluate(F)
letters={
 'B1_V3': V(2)*3,
 'B6_Tz': [HALF(2)],
 'B7_sigma': [P(2)],
 'B8_e': [E(2)],
 'B10': V(1)+V(2)*2+V(1)+V(2)*2,
 'B10rev': V(2)*2+V(1)+V(2)*2+V(1),
 'B10swap': V(1)*2+V(2)+V(1)*2+V(2),
 'B10swaprev': V(2)+V(1)*2+V(2)+V(1)*2,
}
qs=symbols('q')
out={}
for name,b in letters.items():
    tr,chi=R.evaluate(F+b)
    r=tr/trF
    re=factor(r.as_expr())
    rnum=mp.mpf(1)*0
    f=lambda x: mp.mpf(r.numer.as_expr().subs(qs,x).evalf(70))/mp.mpf(r.denom.as_expr().subs(qs,x).evalf(70))
    from sympy import lambdify
    fn=lambdify(qs,r.as_expr(),'mpmath')
    L0=-mp.log(fn(Q0))
    r1=r.as_expr().subs(qs,1)
    # mirror: r(1/q)
    rm=K(r.as_expr().subs(qs,1/qs))
    # reading-3 minima at q0
    neg=[]
    for m in range(1,7):
        for rr,c in enumerate(chi[m]):
            cf=lambdify(qs,c.as_expr(),'mpmath')
            val=cf(Q0)
            if val<0: neg.append((m,(m-rr,rr),mp.nstr(val,12),str(factor(c.as_expr()))))
    print(name,'\n  r2 =',re,'\n  r2(1) =',r1,' L(q0)=',mp.nstr(L0,20),' mirror-invariant:',rm==r,'\n  reading3 negatives:',neg)
    out[name]=dict(r2=str(re),r2_at_1=str(r1),L_q0=mp.nstr(L0,40),mirror_invariant=(rm==r),neg=neg)
atomic_write_json('deuteron.json', out, indent=1, ensure_ascii=True)
