import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import sys, json; sys.path.insert(0,'.')
from hecke_exact import *
from sympy import factor, symbols, series, log, sqrt, simplify, lambdify, Rational, cancel
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
mp.mp.dps=60
Q0=+Q_MP  # proton pin (registry)
R=Rep(6); qs=symbols('q'); hs=symbols('h',positive=True)
F=V(0)*3+V(3)*3
trF,_=R.evaluate(F)
words={'V3':V(2)*3,'Tz':[HALF(2)],'e':[E(2)],'B10':V(1)+V(2)*2+V(1)+V(2)*2,'B10rev':V(2)*2+V(1)+V(2)*2+V(1)}
qofh=(hs+sqrt(hs**2+4))/2
res={}
for name,w in words.items():
    tr,chi=R.evaluate(F+w)
    r=(tr/trF).as_expr()
    Lser=series(-log(r.subs(qs,qofh)),hs,0,7).removeO()
    print(name,'L2 series in h:',Lser)
    rows=[]
    for m in range(1,7):
        for rr,c in enumerate(chi[m]):
            ce=c.as_expr(); v1=ce.subs(qs,1); vq=lambdify(qs,ce,'mpmath')(Q0)
            lead=None
            if v1==0:
                s=series(ce.subs(qs,qofh),hs,0,6).removeO()
                lead=str(s.as_ordered_terms()[-1]) if s!=0 else '0'
            rows.append(dict(m=m,block=[m-rr,rr],at_q1=str(v1),at_q0=mp.nstr(vq,20),lead_h=lead))
    mn=min(rows,key=lambda d:mp.mpf(d['at_q0']))
    print('  min level char at q0:',mn)
    print('  zero-at-q1 chars:',[(d['m'],d['block'],d['lead_h'],d['at_q0'][:10]) for d in rows if d['at_q1']=='0'])
    res[name]=dict(L2_series=str(Lser),levels=rows,r2=str(factor(r)))
atomic_write_json('levels.json', res, indent=1, ensure_ascii=True)
# Tz block certificate in h
tr,chi=R.evaluate(F+[HALF(2)])
c=chi[4][2].as_expr()
t1=R.evaluate(V(0)*3)[0].as_expr()
print('t1 =',factor(t1))
print('Tz (2,2)/[-(h^3/2)(2+h^2)(3+h^2) t1] =', simplify(cancel(c/(-(qs-1/qs)**3/2*(2+(qs-1/qs)**2)*(3+(qs-1/qs)**2)*t1))))
