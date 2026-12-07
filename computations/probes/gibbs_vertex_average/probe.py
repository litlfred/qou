import sys
from pathlib import Path
_ROOT=Path(__file__).resolve().parents[3]
for _p in ('tools/qou-substrate/python','computations/substrate','computations'):
    sys.path.insert(0,str(_ROOT/_p))
from q_parameter import Q_MP  # noqa: E402
import sympy as sp
q=sp.symbols('q',positive=True)
o=(q-1/q)/(q+1/q)
pp=q/(q+1/q); pm=(1/q)/(q+1/q)
ok=lambda e: sp.simplify(e)==0
G1=ok(pp-(1+o)/2) and ok(pm-(1-o)/2)
avg=(q+1/q)/2
G2=ok(avg/q-1/(1+o)) and ok(avg/q-sp.Rational(1,2)/pp)
# V(x)V product Gibbs state
p_pp=pp**2
G3=ok(sp.Rational(1,4)/p_pp-(1+o)**-2)
# trace decomposition: spin1 block weight [3]/[2]^2, ++ is weight q^2 within spin1 (K⊗K=q^2)
two=q+1/q; three=q**2+1+q**-2
p_pp_trace=(q**2)/two**2   # K⊗K eigenvalue q^2 over [2]^2
G4=ok(p_pp_trace-p_pp) and ok(three+1-two**2)
# fused: one shared state
G5=ok(sp.Rational(1,2)/pp-(1+o)**-1)
qv=sp.Float(str(Q_MP),30)
print('G1',G1,'G2',G2,'G3',G3,'G4',G4,'G5(k=1 for shared state)',G5)
print('o',o.subs(q,qv).evalf(10),'(1+o)^-2',((1+o)**-2).subs(q,qv).evalf(10),'(1+o)^-1',((1+o)**-1).subs(q,qv).evalf(10))
print('needed F_req: see neutron_vertex_factor/result.json')
