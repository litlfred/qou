"""Inputs for the uniqueness of c*ln tau on cut products (QOU.MassTheory.LogEnergyUniqueness).

Checks: the two-row weights are positive (so tau(x^dag x) >= 0 on the TL quotient); the paired
piece traces of the pn, pp and nn atom words at the proton pin; a PSLQ search for an integer
relation among their logs; and the size of the one-loop defect z(1+hz-z^2) against z^3.
Run from the qou root:
    python3 computations/probes/energy_bridge/log_uniqueness_inputs.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys, importlib.util
from pathlib import Path
ROOT = Path.cwd()
spec = importlib.util.spec_from_file_location("eat", ROOT/"computations/probes/local_hamiltonian/exact_atom_trace.py")
E = importlib.util.module_from_spec(spec); sys.argv=["x"]; spec.loader.exec_module(E)
for _p in (ROOT / "computations" / "substrate", ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))
from _precision import set_compute_dps  # noqa: E402
mp = E.mp
set_compute_dps(max(60, mp.mp.dps))
# E1.1 two-row weights positive (exact check via sympy)
from sympy import symbols, simplify, Poly, expand as sympy_expand
q = symbols('q', positive=True)
def qi(d): return sum(q**(d-1-2*k) for k in range(d))
for n in range(2, 13):
    for r in range(n//2+1):
        w = qi(n-2*r+1)/qi(2)**n
        assert all(c > 0 for c in Poly(sympy_expand(qi(n-2*r+1)*q**(n+2)), q).coeffs())  # Laurent poly with positive coeffs
print("E1.1 two-row weights y(n,r) = [n-2r+1]/[2]^n are positive Laurent ratios for n<=12: OK")
# piece paired traces at q0
vals = {}
for Z,N,label in [(1,1,"pn"),(2,0,"pp"),(0,2,"nn")]:
    w = E.M.atom_braid_word_3A(Z, N, q=E.q)
    tr, trp, ps = E.trace_factored(w)
    for i,p in enumerate(ps):
        s,_ = E.shift(p); n = E.strands(s)
        t = E.tr_word(E.dag(s)+s, n)
        vals[f"{label}:piece{i}(n={n},len={len(s)})"] = t
uniq = {}
for k,v in vals.items():
    key = mp.nstr(v, 30)
    uniq.setdefault(key, []).append(k)
print("distinct paired piece traces tau(a^dag a) at q0:")
for k,ks in uniq.items(): print("  ", k, ks)
L = [mp.log(mp.mpf(k)) for k in uniq]
rel = mp.pslq(L, maxcoeff=10**6, maxsteps=10**6)
print("E1.3 PSLQ integer relation among ln tau values (height<=1e6):", rel)
# E1.2 counterexample: two additive functionals agreeing in form on pieces but not c*ln
z = E.z; h = E.h
print("letter norms: 1+hz =", mp.nstr(1+h*z,20), "  1-h(z-h) =", mp.nstr(1-h*(z-h),20))
# Kotecky-Preiss smallness claim in the pasted map: z(1+hz-z^2) vs z^3
d = z*(1+h*z-z**2)
print("one-loop defect z(1+hz-z^2) =", mp.nstr(d,15), " z^3 =", mp.nstr(z**3,15), " ratio =", mp.nstr(d/z**3,15))
